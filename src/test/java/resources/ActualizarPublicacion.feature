Feature: Actualizar una publicación existente con PUT

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: Actualizar el post con ID 1
    Given path '/posts/1'
    And request
    """
    {
      "id": 1,
      "title": "Título actualizado Prueba PUT",
      "body": "Este es el nuevo contenido enviado desde Karate",
      "userId": 1
    }
    """
    When method PUT
    Then status 200
    And match response ==
    """
    {
      "id": 1,
      "title": "Título actualizado Prueba PUT",
      "body": "Este es el nuevo contenido enviado desde Karate",
      "userId": 1
    }
    """
    And match response.title == "Título actualizado Prueba PUT"