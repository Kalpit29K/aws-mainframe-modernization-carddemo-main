      ******************************************************************
      * Program     : CODEAD01.CBL
      * Application : CardDemo
      * Type        : CICS COBOL Program
      * Function    : Duplicate card request screen (DEAD CODE - no
      *               transaction mapped, never XCTLed to)
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CODEAD01.
       AUTHOR.     AWS.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 WS-VARIABLES.
         05 WS-PGMNAME                 PIC X(08) VALUE 'CODEAD01'.
         05 WS-TRANID                  PIC X(04) VALUE 'CD99'.
         05 WS-MESSAGE                 PIC X(80) VALUE SPACES.
         05 WS-RESP-CD                 PIC S9(09) COMP VALUE ZEROS.
         05 WS-REAS-CD                 PIC S9(09) COMP VALUE ZEROS.

       COPY COCOM01Y.
       COPY COTTL01Y.
       COPY CSDAT01Y.
       COPY CSMSG01Y.
       COPY DFHAID.
       COPY DFHBMSCA.

       LINKAGE SECTION.
       01  DFHCOMMAREA.
         05  LK-COMMAREA                           PIC X(01)
             OCCURS 1 TO 32767 TIMES DEPENDING ON EIBCALEN.

       PROCEDURE DIVISION.
       MAIN-PARA.
           MOVE SPACES TO WS-MESSAGE.

           IF EIBCALEN = 0
               PERFORM SEND-DEAD-SCREEN
           ELSE
               EVALUATE EIBAID
                   WHEN DFHENTER
                       PERFORM PROCESS-ENTER-KEY
                   WHEN DFHPF3
                       PERFORM RETURN-TO-MENU
                   WHEN OTHER
                       MOVE CCDA-MSG-INVALID-KEY TO WS-MESSAGE
                       PERFORM SEND-DEAD-SCREEN
               END-EVALUATE
           END-IF.

           EXEC CICS RETURN
                     TRANSID (WS-TRANID)
                     COMMAREA (CARDDEMO-COMMAREA)
                     LENGTH(LENGTH OF CARDDEMO-COMMAREA)
           END-EXEC.

       PROCESS-ENTER-KEY.
           MOVE 'DUPLICATE CARD REQUEST NOT IMPLEMENTED' TO WS-MESSAGE.
           PERFORM SEND-DEAD-SCREEN.

       SEND-DEAD-SCREEN.
           PERFORM POPULATE-HEADER-INFO.
           EXEC CICS SEND TEXT
                     FROM(WS-MESSAGE)
                     LENGTH(LENGTH OF WS-MESSAGE)
                     ERASE
                     FREEKB
           END-EXEC.

       RETURN-TO-MENU.
           EXEC CICS XCTL
               PROGRAM ('COMEN01C')
               COMMAREA(CARDDEMO-COMMAREA)
           END-EXEC.

       POPULATE-HEADER-INFO.
           MOVE FUNCTION CURRENT-DATE  TO WS-CURDATE-DATA
           MOVE WS-CURDATE-MONTH       TO WS-CURDATE-MM
           MOVE WS-CURDATE-DAY         TO WS-CURDATE-DD
           MOVE WS-CURDATE-YEAR(3:2)   TO WS-CURDATE-YY.
      *
      * DEAD CODE: No CSD transaction entry points to this program.
      * Never referenced via XCTL or LINK from any active program.
      *
