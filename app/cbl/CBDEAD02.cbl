      ******************************************************************
      * Program     : CBDEAD02.CBL
      * Application : CardDemo
      * Type        : BATCH COBOL Program
      * Function    : Archive old transactions (DEAD CODE - never called)
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID.    CBDEAD02.
       AUTHOR.        AWS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT TRANFILE-FILE ASSIGN TO TRANFILE
                  ORGANIZATION IS INDEXED
                  ACCESS MODE  IS SEQUENTIAL
                  RECORD KEY   IS FD-TRAN-ID
                  FILE STATUS  IS TRANFILE-STATUS.

           SELECT ARCHFILE-FILE ASSIGN TO ARCHFILE
                  ORGANIZATION IS SEQUENTIAL
                  ACCESS MODE  IS SEQUENTIAL
                  FILE STATUS  IS ARCHFILE-STATUS.

       DATA DIVISION.
       FILE SECTION.
       FD  TRANFILE-FILE.
       01  FD-TRANFILE-REC.
           05 FD-TRAN-ID                        PIC 9(16).
           05 FD-TRAN-DATA                      PIC X(334).

       FD  ARCHFILE-FILE.
       01  FD-ARCH-REC                          PIC X(350).

       WORKING-STORAGE SECTION.
       COPY CVTRA05Y.

       01  TRANFILE-STATUS.
           05  TRANFILE-STAT1      PIC X.
           05  TRANFILE-STAT2      PIC X.
       01  ARCHFILE-STATUS.
           05  ARCHFILE-STAT1      PIC X.
           05  ARCHFILE-STAT2      PIC X.

       01  WS-END-OF-FILE          PIC X(01) VALUE 'N'.
       01  WS-ARCH-COUNT           PIC 9(09) VALUE ZEROS.
       01  WS-CUTOFF-DATE          PIC X(10) VALUE '2020-01-01'.

       PROCEDURE DIVISION.
       0000-MAIN.
           DISPLAY 'CBDEAD02 - TRANSACTION ARCHIVE START'.
           PERFORM 1000-OPEN-FILES.
           PERFORM 2000-PROCESS-TRANS
               UNTIL WS-END-OF-FILE = 'Y'.
           PERFORM 9000-CLOSE-FILES.
           DISPLAY 'CBDEAD02 - ARCHIVED ' WS-ARCH-COUNT ' RECORDS'.
           GOBACK.

       1000-OPEN-FILES.
           OPEN INPUT  TRANFILE-FILE.
           IF TRANFILE-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING TRANFILE: ' TRANFILE-STATUS
               STOP RUN
           END-IF.
           OPEN OUTPUT ARCHFILE-FILE.
           IF ARCHFILE-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING ARCHFILE: ' ARCHFILE-STATUS
               STOP RUN
           END-IF.

       2000-PROCESS-TRANS.
           READ TRANFILE-FILE INTO TRAN-RECORD.
           IF TRANFILE-STATUS = '10'
               MOVE 'Y' TO WS-END-OF-FILE
           ELSE IF TRANFILE-STATUS = '00'
               PERFORM 2100-CHECK-DATE
           ELSE
               DISPLAY 'READ ERROR: ' TRANFILE-STATUS
               STOP RUN
           END-IF.

       2100-CHECK-DATE.
           IF TRAN-ORIG-TS(1:10) < WS-CUTOFF-DATE
               WRITE FD-ARCH-REC FROM TRAN-RECORD
               ADD 1 TO WS-ARCH-COUNT
           END-IF.

       9000-CLOSE-FILES.
           CLOSE TRANFILE-FILE.
           CLOSE ARCHFILE-FILE.
      *
      * DEAD CODE: This program is not referenced in any JCL or PROC.
      *
