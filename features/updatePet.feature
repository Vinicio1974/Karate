
Feature: Actualizar nombre y estatus de la mascota

  Background:
    * url karate.properties.baseUrl
    * def petData = read('../data/petData.json')
    * def updatedPet = { id: petData[0].id, name: 'Max', status: 'sold' }

  Scenario: Actualizar mascota
    Given path 'pet'
    And request updatedPet
    When method put
    Then status 200
    And match response.name == 'Max'
    And match response.status == 'sold'
