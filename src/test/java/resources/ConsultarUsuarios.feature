Feature: Consultar usuarios en JSONPlaceholder

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: Obtener los datos del usuario 1
    Given path '/users/1'
    When method GET
    Then status 200
    And match response.name == 'Leanne Graham'
    And match response.email == 'Sincere@april.biz'

  Scenario: Obtener los datos del usuario 2
    Given path '/users/2'
    When method GET
    Then status 200
    And match response.name == 'Ervin Howell'
    And match response.website == 'anastasia.net'
    # 1. Validar la ciudad directamente:
    And match response.address.city == 'Wisokyburgh'

    # 2. Validar la calle:
    And match response.address.street == 'Victor Plains'

    # 3. Y para entrar más profundo a "geo" (latitud y longitud):
    And match response.address.geo.lat == '-43.9509'