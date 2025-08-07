CLASS lcl_validation DEFINITION INHERITING FROM cl_abap_behavior_handler.


  PRIVATE SECTION.

    METHODS:

      get_global_authorizations FOR GLOBAL AUTHORIZATION

        IMPORTING

        REQUEST requested_authorizations FOR connections

        RESULT result,

      validatePrice FOR VALIDATE ON SAVE

        IMPORTING keys FOR connections~validatePrice,

      validateSeatsMax FOR VALIDATE ON SAVE
        IMPORTING keys FOR connections~validateSeatsMax.




ENDCLASS.



CLASS lcl_validation IMPLEMENTATION.

  METHOD get_global_authorizations.

  ENDMETHOD.



  METHOD validateprice.

    DATA:
      failed_record   LIKE LINE OF failed-connections,
      reported_record LIKE LINE OF reported-connections.

    READ ENTITIES OF z01_i_conn IN LOCAL MODE
         ENTITY connections
         FIELDS ( price )
         WITH CORRESPONDING #( keys )
         RESULT DATA(flights).

    LOOP AT flights INTO DATA(connect).

      IF connect-price <= 0.

        failed_record-%tky = connect-%tky.
        APPEND failed_record TO failed-connections.

        reported_record-%tky = connect-%tky.

        reported_record-%msg = new_message( id = 'ZMC_01' number = '000' severity = ms-error ).
        APPEND reported_record TO reported-connections.

      ENDIF.

    ENDLOOP.
   ENDMETHOD.

    METHOD validateSeatsMax.

    READ ENTITIES OF z01_i_conn IN LOCAL MODE
         ENTITY connections
         FIELDS ( SeatsMax )
         WITH CORRESPONDING #( keys )
         RESULT DATA(connections_to_validate).

    LOOP AT connections_to_validate INTO DATA(connection).


      IF connection-SeatsMax > 500.

        APPEND VALUE #( %tky = connection-%tky ) TO failed-connections.

        APPEND VALUE #(
            %tky = connection-%tky
            %msg = new_message(
                     id       = 'ZMC_01'
                     number   = '001' " Mensagem para assentos inválidos
                     severity = ms-error
                     v1       = connection-SeatsMax
                   )
        ) TO reported-connections.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.



ENDCLASS.





*CLASS LHC_Z01_I_CONN DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
*  PRIVATE SECTION.
*    METHODS:
*      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
*        IMPORTING
*           REQUEST requested_authorizations FOR Connections
*        RESULT result,
*      CheckSemanticKey FOR VALIDATE ON SAVE
*            IMPORTING keys FOR Connections~CheckSemanticKey,
*      getPlane FOR DETERMINE ON SAVE
*            IMPORTING keys FOR Connections~getPlane.
*ENDCLASS.
*
*CLASS LHC_Z01_I_CONN IMPLEMENTATION.
*  METHOD GET_GLOBAL_AUTHORIZATIONS.
*  ENDMETHOD.
*
*  METHOD CheckSemanticKey.
*
* READ ENTITIES OF z01_i_conn IN LOCAL MODE
* ENTITY Connections FIELDS ( CarrierId ConnectionId )
* WITH CORRESPONDING #( keys )
* RESULT DATA(connectionss).
*
* LOOP AT connectionss INTO DATA(connections).
* SELECT
* FROM zrap_table
* FIELDS carrier_id AS K1,
*        connection_id AS K2
* WHERE carrier_id = @connections-CarrierId   AND connection_id = @connections-ConnectionId
*
* UNION
*
* SELECT FROM z01dconn
* FIELDS CarrierId AS K1,
*        ConnectionId AS K2
* WHERE carrierid = @connections-CarrierId AND ConnectionId = @connections-ConnectionId
* INTO TABLE @DATA(check_result).
*
* IF check_result IS NOT INITIAL.
*   DATA(message) = me->new_message(
*    id = 'zmc_01'
*    number = '001'
*    severity = ms-error
*    v1 = connections-carrierid
*    v2 = connections-connectionid ).
*
* DATA reported_record LIKE LINE OF reported-connections.
* reported_record-%tky = connections-%tky.
* reported_record-%msg = message.
* reported_record-%element-carrierid = if_abap_behv=>mk-on.
* reported_record-%element-connectionid = if_abap_behv=>mk-on.
* APPEND reported_record TO reported-connections.
*
* DATA failed_record LIKE LINE OF failed-connections.
*
* failed_record-%tky = connections-%tky.
* APPEND failed_record TO failed-connections.
*
* ENDIF.
* ENDLOOP.
*
*  ENDMETHOD.
*
**  METHOD getPlane.
** DATA: read_data TYPE TABLE FOR READ RESULT z01_i_conn.
**
** READ ENTITIES OF z01_i_conn IN LOCAL MODE
** ENTITY connections
** FIELDS ( carrierid planetypeid )
** WITH CORRESPONDING #( keys )
** RESULT read_data.
**
** LOOP AT read_data INTO DATA(connections).
**
**SELECT SINGLE FROM /dmo/flight
**FIELDS carrierid, planetypeid
**WHERE CarrierId = @connections-CarrierId
**INTO ( @connections-CarrierId, @connections-PlaneTypeId )
**
**  ENDMETHOD.
**
**ENDCLASS.
