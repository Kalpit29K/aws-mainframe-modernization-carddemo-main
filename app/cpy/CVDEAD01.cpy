      *****************************************************************
      *  Copybook  : CVDEAD01.CPY
      *  Application: CardDemo
      *  Function   : Loyalty points record layout
      *               DEAD CODE - never COPYed by any program
      *****************************************************************
       01  LOYALTY-RECORD.
           05  LYL-ACCOUNT-ID                    PIC 9(11).
           05  LYL-POINTS-BALANCE                PIC 9(10).
           05  LYL-POINTS-EARNED-YTD             PIC 9(10).
           05  LYL-POINTS-REDEEMED-YTD           PIC 9(10).
           05  LYL-TIER-CODE                     PIC X(02).
               88  LYL-TIER-BRONZE               VALUE 'BR'.
               88  LYL-TIER-SILVER               VALUE 'SV'.
               88  LYL-TIER-GOLD                 VALUE 'GD'.
               88  LYL-TIER-PLATINUM             VALUE 'PT'.
           05  LYL-LAST-ACTIVITY-DATE            PIC X(10).
           05  LYL-EXPIRY-DATE                   PIC X(10).
           05  LYL-STATUS                        PIC X(01).
               88  LYL-ACTIVE                    VALUE 'A'.
               88  LYL-SUSPENDED                 VALUE 'S'.
               88  LYL-CLOSED                    VALUE 'C'.
           05  FILLER                            PIC X(45).
      *
      * DEAD CODE: No program in the corpus COPYs this member.
      *
