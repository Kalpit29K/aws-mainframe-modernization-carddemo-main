      ******************************************************************
      * Program     : CBDEAD01.CBL
      * Application : CardDemo
      * Type        : BATCH COBOL Program
      * Function    : Purge expired accounts (DEAD CODE - never called)
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID.    CBDEAD01.
       AUTHOR.        AWS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ACCTFILE-FILE ASSIGN TO ACCTFILE
                  ORGANIZATION IS INDEXED
                  ACCESS MODE  IS SEQUENTIAL
                  RECORD KEY   IS FD-ACCT-ID
                  FILE STATUS  IS ACCTFILE-STATUS.

           SELECT PURGE-FILE ASSIGN TO PURGFILE
                  ORGANIZATION IS SEQUENTIAL
                  ACCESS MODE  IS SEQUENTIAL
                  FILE STATUS  IS PURGFILE-STATUS.

       DATA DIVISION.
       FILE SECTION.
       FD  ACCTFILE-FILE.
       01  FD-ACCTFILE-REC.
           05 FD-ACCT-ID                        PIC 9(11).
           05 FD-ACCT-DATA                      PIC X(289).

       FD  PURGE-FILE.
       01  FD-PURGE-REC                         PIC X(300).

       WORKING-STORAGE SECTION.
       COPY CVACT01Y.

       01  ACCTFILE-STATUS.
           05  ACCTFILE-STAT1      PIC X.
           05  ACCTFILE-STAT2      PIC X.
       01  PURGFILE-STATUS.
           05  PURGFILE-STAT1      PIC X.
           05  PURGFILE-STAT2      PIC X.

       01  WS-END-OF-FILE          PIC X(01) VALUE 'N'.
       01  WS-PURGE-COUNT          PIC 9(07) VALUE ZEROS.
       01  WS-TODAY                PIC X(10) VALUE SPACES.

       PROCEDURE DIVISION.
       0000-MAIN.
           DISPLAY 'CBDEAD01 - EXPIRED ACCOUNT PURGE START'.
           PERFORM 1000-OPEN-FILES.
           PERFORM 2000-PROCESS-ACCOUNTS
               UNTIL WS-END-OF-FILE = 'Y'.
           PERFORM 9000-CLOSE-FILES.
           DISPLAY 'CBDEAD01 - PURGED ' WS-PURGE-COUNT ' ACCOUNTS'.
           GOBACK.

       1000-OPEN-FILES.
           OPEN INPUT  ACCTFILE-FILE.
           IF ACCTFILE-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING ACCTFILE: ' ACCTFILE-STATUS
               STOP RUN
           END-IF.
           OPEN OUTPUT PURGE-FILE.
           IF PURGFILE-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING PURGFILE: ' PURGFILE-STATUS
               STOP RUN
           END-IF.

       2000-PROCESS-ACCOUNTS.
           READ ACCTFILE-FILE INTO ACCOUNT-RECORD.
           IF ACCTFILE-STATUS = '10'
               MOVE 'Y' TO WS-END-OF-FILE
           ELSE IF ACCTFILE-STATUS = '00'
               PERFORM 2100-CHECK-EXPIRY
           ELSE
               DISPLAY 'READ ERROR: ' ACCTFILE-STATUS
               STOP RUN
           END-IF.

       2100-CHECK-EXPIRY.
           IF ACCT-ACTIVE-STATUS = 'N'
               WRITE FD-PURGE-REC FROM ACCOUNT-RECORD
               ADD 1 TO WS-PURGE-COUNT
           END-IF.

       9000-CLOSE-FILES.
           CLOSE ACCTFILE-FILE.
           CLOSE PURGE-FILE.
      *
      * DEAD CODE: This program is not referenced in any JCL or PROC.
      *
