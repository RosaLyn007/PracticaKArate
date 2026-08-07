Feature: Crear usuarios en JSONPlaceholder

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: Crear un usuario nuevo exitosamente
    Given path '/users'
    And request { "name": "Lina Nuñez", "username": "linapu", "email": "lina@example.com" }
    When method POST
    Then status 201
    And match response.name == 'Lina Nuñez'
    And match response.id == 11

  Scenario: Crear un usuario usando una variable
    * def miUsuario =
    """
    {
      "name": "Rosi Nuñez",
      "username": "Rosipu",
      "email": "Rosi@example.com",
      "address": {
        "city": "Bogotá"
      }
    }
    """
    Given path '/users'
    And request miUsuario
    When method POST
    Then status 201
    And match response.name == 'Rosi Nuñez'