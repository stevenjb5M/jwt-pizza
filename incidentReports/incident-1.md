# Incident: 2026-12-02 19-13-08

## Summary

On Dec 2 between 19:13 and 19:15 UTC, nobody could buy a pizza on JWT Pizza. Every order failed with `Failed to fulfill order at factory`. The cause was a chaos test from the JWT Pizza Factory, which makes every pizza for my service.

My alert `Chaos link in factory response` caught it and called and texted me. I opened the factory's chaos link from the failed order, and orders started working again. All orders failed for about 2.5 minutes. This was a high-severity incident because nobody could buy a pizza.

## Detection

The first order failed at 19:13:08. The chaos link alert fired at 19:13:30, and Grafana IRM called and texted me at 19:14:09. That's about a minute from the first failure to my phone ringing.

My `Pizza order failures` and `Service error logs` alerts also fired a little later.

To find it faster, I could have my alerts check every 30 seconds instead of every minute.

## Impact

For about 2.5 minutes, every pizza order failed. The rest of the site, like the menu and login, kept working.

- Orders tried: 14
- Orders failed: 14
- Revenue lost: about ₿0.70
- Support tickets: 0

![Pizza dashboard during the incident](images/incident-1-dashboard-during-chaos.webp)

On the dashboard, failed pizzas jumped from 0 to 12, and pizzas and revenue per minute dropped to 0.

## Timeline

All times are UTC.

- 2026-12-02 02:48 - I started the chaos from the JWT Pizza Factory page
- 2026-12-02 19:12:57 - Last good order
- 2026-12-02 19:13:08 - First failed order
- 2026-12-02 19:13:30 - `Chaos link in factory response` alert fired
- 2026-12-02 19:14:09 - Grafana IRM called and texted me
- 2026-12-02 19:14:49 - I acknowledged the alert
- 2026-12-02 19:15:07 - `Service error logs` alert fired
- 2026-12-02 19:15:09 - `Pizza order failures` alert fired
- 2026-12-02 19:15:40 - I opened the chaos link and the factory said "Problem resolved. Pizza is back on the menu!"
- 2026-12-02 19:15:47 - First good order after the fix
- 2026-12-02 19:18:19 - I resolved all three alerts in Grafana IRM

## Response

I got the call at 19:14:09 and acknowledged it 40 seconds later. I checked the Pizza dashboard and saw orders failing at the factory.

![Alert acknowledged in Grafana IRM](images/incident-1-alert-acknowledged.webp)

## Root cause

The pizza factory started failing every order because of a chaos test. My service calls the factory once for every order and has no backup, so when the factory fails, the order fails.

## Resolution

Each failed order came back with a `followLinkToEndChaos` link from the factory. I opened it, the factory said the problem was resolved, and the next order worked.

![Factory confirming the chaos was resolved](images/incident-1-chaos-resolved.webp)

To fix it faster next time, I could put the chaos link right in the alert so I can open it from my phone.

## Prevention

This is the first time this has happened. Any outside service my site depends on could fail the same way.

## Action items

1. Have alerts check every 30 seconds
1. Put the chaos link in the alert message
1. Add a dashboard panel for factory errors and speed
1. Retry failed factory orders so one bad response doesn't fail a customer's order

## Changes made

All my alerts fired, so I didn't need to change anything. Before the chaos I added a `Chaos link in factory response` alert that fires when a factory response in my logs has a chaos link. It was the first alert to go off.
