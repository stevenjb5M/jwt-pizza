Justin Forester Chapman and Steven Brown

## Self attacks
### J. Forester Chapman:
| Item | Result |
| :---: | :---: |
| Date | December 6, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Broken Access Control |
| Severity | 2 |
| Description | Modified Delete request from a diner account deleted a diners account |
| Images | <img width="809" height="633" alt="Screenshot 2026-12-06 at 8 52 03 PM" src="https://github.com/user-attachments/assets/40016597-1a44-4373-b0b3-48fe48043585" /> There used to be a diner named Phillip, the Admin account was not used to remove him |
| Corrections | Require administrator authorization for Delete-user endpoint |

| Item | Result |
| :---: | :---: |
| Date | December 6, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Broken Access Control |
| Severity | 2 |
| Description | Modified Delete request from a diner account deleted a franchise |
| Images | <img width="809" height="235" alt="Screenshot 2026-12-06 at 9 44 45 PM" src="https://github.com/user-attachments/assets/5f898e18-3570-4c11-b5f1-68e5492ade48" /> There used to be a franchise called DoomedFranchise, the Admin account was not used to delete it |
| Corrections | Require administrator authorization for Delete-franchise endpoint |

| Item | Result |
| :---: | :---: |
| Date | December 6, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Broken Access Control |
| Severity | 1 |
| Description | Modified Get request from a diner account acquired user info |
| Images | <img width="901" height="673" alt="Screenshot 2026-12-06 at 10 24 28 PM" src="https://github.com/user-attachments/assets/3a83ebad-105a-43ac-8617-efe746b3c0a5" /> Diner requested user-listing and received the names, emails, roles, and franchise id's of other users |
| Corrections | Require administrator authorization for user-listing endpoint |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Mishandled Exceptions |
| Severity | 1 |
| Description | A ' in the Username of the updateUser function caused an error, which returned MySQL error details, internal file paths, function names, and stack traces |
| Images | <img width="701" height="550" alt="Screenshot 2026-12-07 at 9 54 25 AM" src="https://github.com/user-attachments/assets/24b138d4-4c14-493a-a61f-a73f29e5b756" /> Server information is sent to client |
| Corrections | Have the backend’s default error handler in service.js not return err.message and err.stack to the client, keep that only send that in server-side logs |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Insecure Design |
| Severity | 3 |
| Description | The price value of the JSON order request can be modified |
| Images | <img width="701" height="550" alt="Screenshot 2026-12-07 at 11 37 08 AM" src="https://github.com/user-attachments/assets/33334f60-3217-4e21-8cee-3f10e6c6ac3d" /> jeff frank ordered 3 pizzas for free |
| Corrections | The backend should retrieve menu prices directly from the database and calculate order totals server-side. |
  
### Steven Brown:
| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Insecure Design |
| Severity | 3 |
| Description | Modified the price field of the JSON order request; a diner ordered 3 pizzas at -99 each and the server accepted it |
| Images | *(screenshot)* Order #1140 accepted at a client-chosen negative price |
| Corrections | Ignore the client price and calculate order totals server-side from the menu prices in the database |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Mishandled Exceptions |
| Severity | 1 |
| Description | Malformed JSON sent to the auth endpoint returned the error message and full stack trace with internal file paths |
| Images | *(screenshot)* Stack trace and server paths sent to the client |
| Corrections | Have the default error handler in service.js log err.message/err.stack server-side only and return a generic message |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Security Misconfiguration |
| Severity | 1 |
| Description | The public /api/docs endpoint returned the internal RDS database hostname and factory config |
| Images | *(screenshot)* Database host disclosed on a public endpoint |
| Corrections | Remove the config block (db host and factory url) from the /api/docs response |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Security Misconfiguration |
| Severity | 2 |
| Description | A request with a spoofed Origin was reflected back in Access-Control-Allow-Origin with Allow-Credentials true, defeating same-origin protection |
| Images | *(screenshot)* Arbitrary origin reflected with credentials enabled |
| Corrections | Reflect only allow-listed origins and send credentials only to those |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | jwt-pizza-service repository |
| Classification | Vulnerable and Outdated Components |
| Severity | 1 |
| Description | npm audit reported known high and critical vulnerabilities in the service's dependencies (node-tar via bcrypt, and others) |
| Images | *(screenshot)* npm audit output showing critical/high advisories |
| Corrections | Upgrade dependencies (bcrypt to 6) and add an npm audit step to the CI pipeline |

## Peer attacks
### J. Forester Chapman attacks on Steven Brown:
| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Mishandled Exceptions |
| Severity | 0 |
| Description | A ' in the Username of the updateUser function tried caused an error to expose server side info |
| Images | <img width="701" height="391" alt="Screenshot 2026-12-07 at 3 33 47 PM" src="https://github.com/user-attachments/assets/65ddee54-899d-4c7a-bca6-e9ddca9fb123" /> Server information is not sent to client |
| Corrections | Attack Failed, No fix needed |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Broken Access Control |
| Severity | 0 |
| Description | Attempted to pull up the user list as a diner |
| Images | <img width="702" height="447" alt="Screenshot 2026-12-07 at 3 47 24 PM" src="https://github.com/user-attachments/assets/4cf7fcf7-f31f-4918-b9d6-317648832e14" /> Diner cannpt access user list |
| Corrections | Attack Failed, No fix needed |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Broken Access Control |
| Severity | 0 |
| Description | Modified Delete request from a diner account failed to delete a diners account |
| Images | <img width="772" height="418" alt="Screenshot 2026-12-07 at 3 56 07 PM" src="https://github.com/user-attachments/assets/0ae337a7-c57f-4a06-b4d3-d167160d8e5c" /> Tom Bombadil Was not removed |
| Corrections | Attack Failed, No fix needed |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Injection |
| Severity | 2 |
| Description | Used a ' in the text box of update user to cause a SQL injection and change a users name to something wrong |
| Images | <img width="708" height="442" alt="Screenshot 2026-12-07 at 4 07 48 PM" src="https://github.com/user-attachments/assets/19693cb2-411d-4859-b619-418e6e155214" /> SQLi Proof means that user provided text can alter the structure of the SQL statement |
| Corrections | Replace dynamically constructed SQL values with parameterized queries. |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.jwtpizza.click/ |
| Classification | Broken Access Control |
| Severity | 0 |
| Description | Attempted to Create a user with admin level access, it was made as a diner anyway |
| Images | <img width="708" height="442" alt="Screenshot 2026-12-07 at 4 23 12 PM" src="https://github.com/user-attachments/assets/66c21596-9596-4a3d-ae2b-16dfaae992ec" /> Usurper made but as a diner |
| Corrections | Attack Failed, No fix needed |

### Steven Brown attacks on J. Forester Chapman:
| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Broken Access Control |
| Severity | 0 |
| Description | I tried to pull the full list of users while logged in as a regular diner account. This normally requires admin privileges. The call came back 403 unauthorized, so his site blocked me. |
| Images |  |
| Corrections | None needed, the user-listing endpoint already requires admin authorization |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Insecure Design |
| Severity | 0 |
| Description | I tried passing in a $0 price on the order endpoint from the frontend. But the server corrected it with the menu price, so the order went through at the real price instead of free. |
| Images |  |
| Corrections | None needed, the server recalculates order prices from the menu |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Security Misconfiguration |
| Severity | 1 |
| Description | I pinged his /api/docs endpoint. The result had the config on it, with the hosting domain and what platform (AWS) it was on. This gives an attacker a direction to go. The principle here is least information, don't give out information you don't have to. |
| Images |  |
| Corrections | Remove the config block (db host and factory url) from the /api/docs response |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Broken Access Control |
| Severity | 0 |
| Description | I tried registering a new user and passing in the role of a admin, then calling an admin endpoint. The api successfully rejected it with 403. |
| Images |  |
| Corrections | None needed, the server hardcodes the diner role and ignores any roles sent by the client |

| Item | Result |
| :---: | :---: |
| Date | December 7, 2026 |
| Target | https://pizza.foresterspizzawebsite.click/ |
| Classification | Mishandled Exceptions |
| Severity | 0 |
| Description | I tried sending bad input to a few endpoints. He had it pretty locked down, no error messages exposed any information. |
| Images |  |
| Corrections | None needed, errors return a generic message with no stack trace (a bad-type order still 500s, which is a minor robustness issue but not a leak) |

## Combined summary of learnings
Forester: I learned to include certain functionality in the backend such as error reporting, price calculation, and administrator authorization. I also learned to scrub user inputs so they can't do SQL injections.

Steven: I learned that the client should never have the power to pass on data that the server should own. I also learned more about SQL injection and how to prevent it.

## Star Rating.
J. Forester Chapman: 5 Stars
Steven Brown: 5 Stars
