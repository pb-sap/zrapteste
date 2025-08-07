CLASS zsymbol_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zsymbol_test IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  out->write( 'Hello World!'(001) ).
  out->write( 'How are you?'(hau) ).

  ENDMETHOD.
ENDCLASS.
