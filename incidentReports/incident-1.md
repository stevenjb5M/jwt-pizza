# Incident: YYYY-MM-DD HH-mm-ss

> [!IMPORTANT]
> DRAFT. Fill in every `TODO` with real times, numbers, and screenshots from Grafana after the incident. Delete this note when done.

## Summary

Between TODO:start and TODO:end UTC on TODO:date, users of JWT Pizza TODO:symptom (for example: could not buy pizzas, saw "Failed to fulfill order at factory", waited TODO seconds for orders, or received pizzas that failed verification). The event was triggered by a chaos test injected by the JWT Pizza Factory, the third-party service that makes every pizza.

The JWT Pizza Service depends on the factory for every order, so the factory failure passed straight through to customers. The event was detected by the Grafana alert `TODO:alert name`, which paged the on-call engineer through Grafana OnCall. The engineer found the factory's chaos report link in the order response and logs, followed it to end the chaos, and confirmed orders recovered. This TODO:severity incident affected TODO% of pizza orders for TODO minutes.

## Detection

This incident was detected when the `TODO:alert name` alert fired at TODO:time UTC and the on-call engineer was paged by TODO:SMS / push / email.

TODO: say how long it took between the first failed order and the page (pending period plus evaluation interval).

To cut detection time in half, TODO (for example: shorten the pending period from 5m to 2m, add a second alert on pizza failure count instead of only latency).

## Impact

For TODO minutes between TODO:start and TODO:end UTC on TODO:date, TODO% of pizza orders TODO:symptom.

- Orders attempted during the incident: TODO
- Orders that failed: TODO
- Highest order latency: TODO ms
- Revenue lost: TODO
- Support tickets: 0 (test environment)

TODO: paste a screenshot of the Grafana dashboard during the incident.

## Timeline

All times are UTC.

- _TODO_ - Chaos initiated from the JWT Pizza Factory vendor page
- _TODO_ - First failed or slow pizza order (first spike on the dashboard)
- _TODO_ - Alert `TODO` changed to Pending
- _TODO_ - Alert fired and OnCall paged the engineer
- _TODO_ - Engineer acknowledged the alert
- _TODO_ - Engineer opened the Grafana dashboard and logs and saw TODO
- _TODO_ - Engineer found `followLinkToEndChaos` in the factory response
- _TODO_ - Engineer followed the link; factory reported chaos resolved
- _TODO_ - Pizza success rate and latency back to normal
- _TODO_ - Alert resolved

## Response

After receiving a page at TODO UTC, the on-call engineer (TODO:your name) acknowledged it at TODO UTC in Grafana OnCall and started working from the Pizza dashboard.

TODO: note any delays (for example, phone on silent, alert only went to email).

## Root cause

The JWT Pizza Factory, a third-party dependency, began TODO:failing / slowing / sending bad pizza JWTs because of an injected chaos test. The JWT Pizza Service has no fallback for the factory: every order makes one synchronous call to the factory, so any factory problem becomes a customer-facing problem.

## Resolution

TODO: describe exactly what you saw. Example:

The Grafana logs for `POST /api/order` showed factory responses with status TODO and a `reportUrl`. The JWT Pizza Service passes that link back to the caller as `followLinkToEndChaos`. Opening that link reported the problem to the factory, which ended the chaos. New orders succeeded right after, and the alert went back to Normal at TODO UTC.

To cut time to mitigation in half: keep the chaos traffic script running so the link is captured in `chaosLog.txt` the moment the first order fails.

## Prevention

No earlier incident had the same root cause. The same failure mode (an outside dependency failing) could affect any service JWT Pizza calls synchronously.

## Action items

1. TODO: alert rule changes listed below
1. Add a dashboard panel for factory response status and latency
1. Add an alert on pizza verify failures, not only on order failures
1. Consider a retry with backoff, or a queue, for factory orders so one bad response does not fail the customer's order

## Changes made

TODO: if an alert did not fire, list each new or changed rule here (name, query, threshold, pending period). If nothing changed, say "All alerts fired as expected; no changes made."
