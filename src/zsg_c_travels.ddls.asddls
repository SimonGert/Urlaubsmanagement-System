@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Protection View'
@Search.searchable: true
@Metadata.allowExtensions: true
define root view entity ZSG_C_Travels
  provider contract transactional_query
  as projection on ZSG_R_Travel
{
  key TravelUuid,
      TravelId,
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Agency_StdVH', element: 'AgencyID' } }]
      AgencyId,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'Zsg_I_CustomerVH', element: 'CustomerId' } }]
      CustomerId,
      BeginDate,
      EndDate,
      BookingFee,
      TotalPrice,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_CurrencyStdVH', element: 'Currency' } }]
      CurrencyCode,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
      Description,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZSG_I_STATUSVH', element: 'Status' } }]
      Status,

      /*Adminastrative Data*/
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      
      /* Transient Data */
      CustomerName,
      BeginDateCriticality,
      StatusCriticality,

      /* Associations */
      _Bookings : redirected to composition child Zsg_C_Bookings

}
