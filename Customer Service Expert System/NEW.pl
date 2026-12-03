% Start point of the program
start :-
    write('Press any key to continue...'),nl,
    get_single_char(_), % Wait for user to press a key
    welcome_message, % Display a welcome message
    main_menu. % Proceed to the main menu

% Main menu handler
main_menu :-
    write('Would you like to see a list of issues in each category? (y/n)'), nl,
    get_user_input(Answer),
    handle_main_menu_choice(Answer). % Handle the user's response

% Function to display the welcome message
welcome_message :-
    nl, write('----------------------------------------------------------------------------------------------------------------'), nl,
    write('****************************************************************************************************************'), nl,
    write('--------------------------------------- E-payments and digital finance solutions ---------------------------------'), nl,
    write('------------------------------------------ Welcome to Customer Service Support ----------------------------------'), nl,
    write('****************************************************************************************************************'), nl,
    write('----------------------------------------------------------------------------------------------------------------'), nl,
    write('----------------------------------------------------------------------------------------------------------------'), nl,
    write('----------------------------------------------------------------------------------------------------------------'), nl.

% Function to handle the main menu choice
handle_main_menu_choice('y') :-
    write('Would you like to continue or see the list of issues? (y/n)'), nl,
    get_user_input(Answer),
    handle_continue_or_list(Answer). % Decide next action based on input

handle_main_menu_choice('n') :-
    prompt_for_issue. % Directly ask the user to describe their issue

handle_main_menu_choice(_) :-
    write('Invalid choice. Please enter "y" or "n".'), nl,
    main_menu. % Loop back to the main menu for valid input

% Function to handle continue or list choice
handle_continue_or_list('n') :-
    prompt_for_issue. % Prompt the user to describe their issue

handle_continue_or_list('y') :-
    display_all_issues, % Display the list of all issues
    prompt_for_issue. % Ask the user for their issue

handle_continue_or_list(_) :-
    write('Invalid choice. Please enter "y" or "n".'), nl,
    handle_main_menu_choice('y'). % Restart the choice with a valid input prompt

% Function to handle additional issues
handle_another_issues('n') :-
    write('Thank you for contacting customer service.'). % End the session

handle_another_issues('y') :-
    prompt_for_issue. % Prompt for the next issue

handle_another_issues(_) :-
    write('Invalid choice. Please enter "y" or "n".'), nl,
    get_user_input(Answer),
    handle_another_issues(Answer). % Retry with valid input

% Function to prompt the user to enter their issue
prompt_for_issue :-
    write('Please enter your issue:'), nl,
    get_user_input(Issue),
    handle_query(Issue). % Handle the user's issue

% Function to get user input as a string
get_user_input(Input) :-
    read_line_to_codes(user_input, Codes), % Read input from the user
    atom_codes(Input, Codes). % Convert codes to atom

% Function to handle user queries
handle_query(Issue) :-
    (
        issue(Category, Issue), % Check if the issue exists
        resolve_issue(Category), % Provide resolution steps based on category
        nl,
        write('Do you have another issue? (y/n) '), nl,
        get_user_input(Answer),
        handle_another_issues(Answer) % Handle additional issues
    ) ; (
        write('Sorry, I couldn\'t find a solution for that issue.'), nl,
        display_all_issues, % Show available issues
        prompt_for_issue % Ask for another issue
    ).

% Function to display all issues in each category
display_all_issues :-
    write('List of available issues:'), nl,
    display_issues(account_management), % Display issues related to account management
    display_issues(billing), % Display issues related to billing
    display_issues(security), % Display security issues
    display_issues(subscription), % Display subscription-related issues
    display_issues(support), % Display support issues
    display_issues(troubleshooting). % Display troubleshooting issues

% Function to display issues for a specific category
display_issues(Category) :-
    write('Category: '), write(Category), nl,
    forall(issue(Category, Issue), % Display all issues for the given category
           (write('- '), write(Issue), nl)). % Format issue output

% Facts about various categories of issues
% Account Management
issue(account_management, 'I forgot my password'). % User forgot their password
issue(account_management, 'I need to update my contact information'). % Update contact info
issue(account_management, 'I want to change my email address'). % Change email
issue(account_management, 'I want to delete my account'). % Account deletion

% Billing
issue(billing, 'How much does it charge per transaction?'). % Transaction charges
issue(billing, 'Vouchers and Promo codes'). % Discount vouchers and promo codes
issue(billing, 'I want to request a refund'). % Refund requests

% Security
issue(security, 'I need help with two-factor authentication'). % 2FA support
issue(security, 'I think someone signed into my account'). % Unauthorized login

% Subscription
issue(subscription, 'I want to cancel my subscription'). % Cancel subscription
issue(subscription, 'I want to upgrade/downgrade my subscription'). % Upgrade/downgrade subscription

% Support
issue(support, 'I want to contact customer support'). % Customer support
issue(support, 'I want to provide feedback or suggestions'). % Feedback and suggestions

% Troubleshooting
issue(troubleshooting, 'My device keeps restarting'). % Device-related issues
issue(troubleshooting, 'There is a system crash in my area'). % System crash in a specific area

% Predicate for resolving issues based on category
resolve_issue(account_management) :- % Instructions for account management issues
    write('To resolve account management issues:'), nl,
    write('1. Visit the account settings page.'), nl,
    write('2. Follow the instructions to reset your password, change your email, update contact information, or delete your account.'), nl,
    write('3. If you need further assistance, contact customer support at 19754.'), nl.

resolve_issue(billing) :- % Instructions for billing issues
    write('To resolve billing issues, contact our billing department at 19754.'), nl.

resolve_issue(security) :- % Instructions for security issues
    write('To manage security settings, visit our website\'s security page.'), nl.

resolve_issue(subscription) :- % Instructions for subscription-related issues
    write('To change subscription plans, visit your nearest branch. For locations, check our website or contact customer support.'), nl.

resolve_issue(support) :- % Support-related guidance
    write('For customer support, visit our website\'s support page or call our hotline at 19754.'), nl.

resolve_issue(troubleshooting) :- % Troubleshooting guidance
    write('For technical support, call 19754 and press #.'), nl.
