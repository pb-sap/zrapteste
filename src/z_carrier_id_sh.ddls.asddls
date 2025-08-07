@AbapCatalog.sqlViewName: 'ZICARRIERSH'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'search help da companhia aerea'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view z_carrier_id_sh as select distinct from /dmo/carrier

 {
    
   @Search.defaultSearchElement: true
  key carrier_id as CarrierID,
  
   @Search.defaultSearchElement: true
  key name as name
}


