Feature: Srasys Academy Login
  As a registered user of Srasys Academy
  I want to log in to the application
  So that I can access my learning dashboard

  Background:
    Given I am on the Srasys Academy login page

  Scenario: Successful login with valid credentials
    When I enter a valid username "student123"
    And I enter a valid password "Password@123"
    And I click on the login button
    Then I should be redirected to the dashboard
    And I should see a welcome message "Welcome student123"

  Scenario: Unsuccessful login with invalid credentials
    When I enter an invalid username "wrongUser"
    And I enter an invalid password "wrongPass"
    And I click on the login button
    Then I should see an error message "Invalid username or password"

  Scenario: Login attempt with empty fields
    When I leave the username field empty
    And I leave the password field empty
    And I click on the login button
    Then I should see a validation message "Username and Password are required"

  Scenario: Login attempt with only username
    When I enter a valid username "student123"
    And I leave the password field empty
    And I click on the login button
    Then I should see a validation message "Password is required"

  Scenario: Login attempt with only password
    When I leave the username field empty
    And I enter a valid password "Password@123"
    And I click on the login button
    Then I should see a validation message "Username is required"
