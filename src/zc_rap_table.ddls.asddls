@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
@AccessControl.authorizationCheck: #CHECK
@ObjectModel.sapObjectNodeType.name: 'ZRAP_TABLE'
define root view entity ZC_RAP_TABLE
  provider contract transactional_query
  as projection on Z01_I_CONN
{
// @Search.defaultSearchElement: true
  key CarrierId,
  key ConnectionId,
  key FlightDate,
  Price,
  @Semantics.currencyCode: true
  CurrencyCode,
  PlaneTypeId,
  SeatsMax,
  SeatsOccupied,
  LocalLastChanged,
  LastChanged,
  CreatedBy,
  ChangedBy
  
}
