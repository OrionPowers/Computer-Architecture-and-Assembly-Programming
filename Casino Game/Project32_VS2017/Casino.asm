INCLUDE Irvine32.inc

.data
    balance DWORD 100
    wager DWORD 20
    selectedWager DWORD ?
    minWager DWORD 5
    maxWager DWORD 50

    ; Local variables (moved here for simplicity)
    playerTotal DWORD ?
    dealerTotal DWORD ?
    choice DWORD ?
    userPick DWORD ?
    ballNumber DWORD ?
    currentCard DWORD ?
    betType DWORD ?
    coinResult DWORD ?
    reel1 DWORD ?
    reel2 DWORD ?
    reel3 DWORD ?

    ; Dice High/Low variables
    diceRoll1 DWORD ?
    diceRoll2 DWORD ?
    diceSum DWORD ?
    highLowPick DWORD ?

    ; Keno variables
    kenoNum1 DWORD ?
    kenoNum2 DWORD ?
    kenoNum3 DWORD ?
    kenoDrawn1 DWORD ?
    kenoDrawn2 DWORD ?
    kenoDrawn3 DWORD ?
    kenoDrawn4 DWORD ?
    kenoDrawn5 DWORD ?
    kenoMatches DWORD ?

    ; Game statistics
    bjWins DWORD 0
    bjLosses DWORD 0
    rouletteWins DWORD 0
    rouletteLosses DWORD 0
    coinWins DWORD 0
    coinLosses DWORD 0
    slotsWins DWORD 0
    slotsLosses DWORD 0
    diceWins DWORD 0
    diceLosses DWORD 0
    kenoWins DWORD 0
    kenoLosses DWORD 0

    ; Menu strings
    welcomeMsg BYTE "Welcome to the Casino!", 0dh, 0ah, 0
    balanceMsg BYTE "Current Balance: $", 0
    separator BYTE 0dh, 0ah, "======================", 0dh, 0ah, 0
    menuMsg BYTE "1-Blackjack | 2-Roulette | 3-Coin Flip | 4-Slots | 5-Dice | 6-Keno: ", 0
    invalidMsg BYTE "Invalid choice! Try again.", 0dh, 0ah, 0
    gameOverMsg BYTE 0dh, 0ah, "======================", 0dh, 0ah, "Game Over! You're out of money!", 0dh, 0ah, 0
    rulesPrompt BYTE "Press R for Rules or any other key to play: ", 0
    pressKeyMsg BYTE "Press any key to continue...", 0dh, 0ah, 0
    
    ; Blackjack strings
    bjTitle BYTE 0dh, 0ah, "=== BLACKJACK ===", 0dh, 0ah, 0
    bjRules BYTE "RULES: Get closer to 21 than dealer without going over.", 0dh, 0ah
            BYTE "Cards are worth 1-11. Hit to draw, Stand to stop.", 0dh, 0ah
            BYTE "Dealer hits until 17+. Win/Lose $20.", 0dh, 0ah, 0dh, 0ah, 0
    youDrawMsg BYTE "You draw: ", 0
    dealerDrawsMsg BYTE "Dealer draws: ", 0
    yourTotalMsg BYTE "Your total: ", 0
    dealerTotalMsg BYTE "Dealer total: ", 0
    hitStandMsg BYTE 0dh, 0ah, "Press 1 to Hit, Press 2 to Stand: ", 0
    bustMsg BYTE 0dh, 0ah, "BUST! You lose $20", 0dh, 0ah, 0
    winMsg BYTE 0dh, 0ah, "You WIN! +$20", 0dh, 0ah, 0
    loseMsg BYTE 0dh, 0ah, "You LOSE! -$20", 0dh, 0ah, 0
    pushMsg BYTE 0dh, 0ah, "PUSH! No money exchanged", 0dh, 0ah, 0
    dealerTurnMsg BYTE 0dh, 0ah, "--- Dealer's Turn ---", 0dh, 0ah, 0
    
    ; Roulette strings
    rouletteTitle BYTE 0dh, 0ah, "=== ROULETTE ===", 0dh, 0ah, 0
    rouletteRules BYTE "RULES: Bet on specific number (0-36), Even, or Odd.", 0dh, 0ah
                  BYTE "Correct number wins $100. Even/Odd match wins $20.", 0dh, 0ah, 0dh, 0ah, 0
    betTypeMsg BYTE "Press 1 for Specific Number, Press 2 for Even, Press 3 for Odd: ", 0
    pickNumberMsg BYTE "Pick a number (0-36): ", 0
    spinMsg BYTE "Spinning the wheel...", 0dh, 0ah, 0
    ballLandedMsg BYTE "Ball landed on: ", 0
    evenBetMsg BYTE "You bet on EVEN numbers", 0dh, 0ah, 0
    oddBetMsg BYTE "You bet on ODD numbers", 0dh, 0ah, 0
    rouletteNumberWinMsg BYTE 0dh, 0ah, "You WIN! +$100", 0dh, 0ah, 0
    rouletteEvenOddWinMsg BYTE 0dh, 0ah, "You WIN! +$20", 0dh, 0ah, 0
    
    ; Coin Flip strings
    coinFlipTitle BYTE 0dh, 0ah, "=== COIN FLIP ===", 0dh, 0ah, 0
    coinFlipRules BYTE "RULES: Simple coin flip - pick Heads or Tails.", 0dh, 0ah
                  BYTE "Coin flips randomly. Match wins $20, wrong loses $20.", 0dh, 0ah, 0dh, 0ah, 0
    pickHeadsOrTails BYTE "Press 1 for Heads, Press 2 for Tails: ", 0
    flippingMsg BYTE "Flipping the coin...", 0dh, 0ah, 0
    headsMsg BYTE "Result: HEADS", 0dh, 0ah, 0
    tailsMsg BYTE "Result: TAILS", 0dh, 0ah, 0
    
    ; Slots strings
    slotsTitle BYTE 0dh, 0ah, "=== SLOT MACHINE ===", 0dh, 0ah, 0
    slotsRules BYTE "RULES: 3 reels spin (1-7). Match all 3 for JACKPOT!", 0dh, 0ah
               BYTE "3 match = +$100 | 2 match = +$20 | No match = -$20", 0dh, 0ah, 0dh, 0ah, 0
    spinningMsg BYTE "Spinning the reels...", 0dh, 0ah, 0
    reelDisplay BYTE "[ ] [ ] [ ]", 0dh, 0ah, 0
    jackpotMsg BYTE 0dh, 0ah, "JACKPOT!!! All 3 match! +$100", 0dh, 0ah, 0
    twoMatchMsg BYTE 0dh, 0ah, "Two match! +$20", 0dh, 0ah, 0
    noMatchMsg BYTE 0dh, 0ah, "No match. -$20", 0dh, 0ah, 0

    ; Dice High/Low strings
    diceTitle BYTE 0dh, 0ah, "=== DICE HIGH/LOW ===", 0dh, 0ah, 0
    diceRules BYTE "RULES: Bet if 2 dice will total HIGH (>7) or LOW (<7).", 0dh, 0ah
              BYTE "Exactly 7 = House wins! Correct bet = +$20, Wrong = -$20", 0dh, 0ah, 0dh, 0ah, 0
    highLowPrompt BYTE "Press 1 for HIGH (>7), Press 2 for LOW (<7): ", 0
    rollingDiceMsg BYTE "Rolling the dice...", 0dh, 0ah, 0
    dice1Msg BYTE "Dice 1: ", 0
    dice2Msg BYTE "Dice 2: ", 0
    diceSumMsg BYTE "Total: ", 0
    houseWinsMsg BYTE 0dh, 0ah, "Exactly 7! HOUSE WINS! -$20", 0dh, 0ah, 0
    highWinMsg BYTE 0dh, 0ah, "HIGH wins! +$20", 0dh, 0ah, 0
    lowWinMsg BYTE 0dh, 0ah, "LOW wins! +$20", 0dh, 0ah, 0

    ; Keno strings
    kenoTitle BYTE 0dh, 0ah, "=== KENO ===", 0dh, 0ah, 0
    kenoRules BYTE "RULES: Pick 3 numbers (1-10). We draw 5 numbers.", 0dh, 0ah
              BYTE "3 matches = +$100 | 2 matches = +$20 | 1 match = +$5 | 0 = -$20", 0dh, 0ah, 0dh, 0ah, 0
    pickNum1Msg BYTE "Pick number 1 (1-10): ", 0
    pickNum2Msg BYTE "Pick number 2 (1-10): ", 0
    pickNum3Msg BYTE "Pick number 3 (1-10): ", 0
    drawingMsg BYTE "Drawing 5 numbers...", 0dh, 0ah, 0
    drawnNumbersMsg BYTE "Drawn: ", 0
    yourNumbersMsg BYTE "Your picks: ", 0
    matchesMsg BYTE "Matches: ", 0
    keno3MatchMsg BYTE 0dh, 0ah, "3 MATCHES! JACKPOT! +$100", 0dh, 0ah, 0
    keno2MatchMsg BYTE 0dh, 0ah, "2 matches! +$20", 0dh, 0ah, 0
    keno1MatchMsg BYTE 0dh, 0ah, "1 match. +$5", 0dh, 0ah, 0
    keno0MatchMsg BYTE 0dh, 0ah, "No matches. -$20", 0dh, 0ah, 0

    ; Wager selection strings
    wagerPrompt BYTE 0dh, 0ah, "Select your wager:", 0dh, 0ah
                BYTE "1 - $5 | 2 - $10 | 3 - $20 | 4 - $50", 0dh, 0ah
                BYTE "Enter choice (1-4): ", 0
    invalidWagerMsg BYTE "Invalid wager! Try again.", 0dh, 0ah, 0
    insufficientFundsMsg BYTE "Insufficient funds! Choose a lower wager.", 0dh, 0ah, 0
    currentWagerMsg BYTE "Current wager: $", 0

    ; Play again strings
    playAgainMsg BYTE 0dh, 0ah, "Play ", 0
    againMsg BYTE " again? (Y/N): ", 0

    ; Visual feedback strings
    lowBalanceWarning BYTE 0dh, 0ah, "*** WARNING: Low balance! ***", 0dh, 0ah, 0
    bigWinMsg BYTE 0dh, 0ah, "*** BIG WIN!!! ***", 0dh, 0ah, 0
    balanceAfterGame BYTE "Balance after game: $", 0

    ; Statistics display strings
    statsHeader BYTE 0dh, 0ah, "======================", 0dh, 0ah
                BYTE "  GAME STATISTICS", 0dh, 0ah
                BYTE "======================", 0dh, 0ah, 0
    bjStatsMsg BYTE "Blackjack    - Wins: ", 0
    rouletteStatsMsg BYTE "Roulette     - Wins: ", 0
    coinStatsMsg BYTE "Coin Flip    - Wins: ", 0
    slotsStatsMsg BYTE "Slots        - Wins: ", 0
    diceStatsMsg BYTE "Dice H/L     - Wins: ", 0
    kenoStatsMsg BYTE "Keno         - Wins: ", 0
    lossesLabel BYTE " | Losses: ", 0
    totalLabel BYTE " | Total: ", 0
    statsFooter BYTE "======================", 0dh, 0ah, 0

    ; Slots animation strings
    spinFrame1 BYTE 0dh, "[ ? ] [ ? ] [ ? ]", 0
    spinFrame2 BYTE 0dh, "[ * ] [ * ] [ * ]", 0

.code
main PROC
    call Randomize  ; Seed random number generator
    
    ; Display welcome message
    mov edx, OFFSET welcomeMsg
    call WriteString
    
GameLoop:
    ; Check if player is broke or has less than minimum wager
    mov eax, balance
    cmp eax, minWager
    jl GameOver

    ; Display balance
    call DisplayBalance

    ; Prompt for wager selection
    call SelectWager

    ; Display separator and menu
    mov edx, OFFSET separator
    call WriteString
    mov edx, OFFSET menuMsg
    call WriteString
    call ReadInt
    
    ; Check choice
    cmp eax, 1
    je PlayBlackjack
    cmp eax, 2
    je PlayRoulette
    cmp eax, 3
    je PlayCoinFlip
    cmp eax, 4
    je PlaySlots
    cmp eax, 5
    je PlayDiceHighLow
    cmp eax, 6
    je PlayKeno

    ; Invalid choice
    mov edx, OFFSET invalidMsg
    call WriteString
    jmp GameLoop
    
PlayBlackjack:
    call Blackjack
    jmp GameLoop
    
PlayRoulette:
    call Roulette
    jmp GameLoop
    
PlayCoinFlip:
    call CoinFlip
    jmp GameLoop
    
PlaySlots:
    call Slots
    jmp GameLoop

PlayDiceHighLow:
    call DiceHighLow
    jmp GameLoop

PlayKeno:
    call Keno
    jmp GameLoop

GameOver:
    mov edx, OFFSET gameOverMsg
    call WriteString

    ; Display statistics before exiting
    call DisplayStatistics

    exit
main ENDP

;---------------------------------------
DisplayBalance PROC
;---------------------------------------
    mov edx, OFFSET balanceMsg
    call WriteString
    mov eax, balance
    call WriteDec
    call Crlf
    ret
DisplayBalance ENDP

;---------------------------------------
SelectWager PROC
; Prompts user to select wager amount from $5, $10, $20, $50
; Validates selection and checks against balance
; Returns: EAX = selected wager amount (5, 10, 20, or 50)
;          Also updates 'wager' variable
;---------------------------------------
SelectWagerStart:
    ; Display wager menu
    mov edx, OFFSET wagerPrompt
    call WriteString
    call ReadInt

    ; Validate input (1-4)
    cmp eax, 1
    jl InvalidWager
    cmp eax, 4
    jg InvalidWager

    ; Convert choice to dollar amount
    cmp eax, 1
    je SetWager5
    cmp eax, 2
    je SetWager10
    cmp eax, 3
    je SetWager20
    cmp eax, 4
    je SetWager50

SetWager5:
    mov eax, 5
    jmp ValidateBalance

SetWager10:
    mov eax, 10
    jmp ValidateBalance

SetWager20:
    mov eax, 20
    jmp ValidateBalance

SetWager50:
    mov eax, 50
    jmp ValidateBalance

ValidateBalance:
    ; Check if balance >= wager
    mov ebx, balance
    cmp ebx, eax
    jl InsufficientFunds

    ; Valid wager - store it
    mov wager, eax

    ; Display selected wager
    mov edx, OFFSET currentWagerMsg
    call WriteString
    mov eax, wager
    call WriteDec
    call Crlf

    mov eax, wager
    ret

InvalidWager:
    mov edx, OFFSET invalidWagerMsg
    call WriteString
    jmp SelectWagerStart

InsufficientFunds:
    mov edx, OFFSET insufficientFundsMsg
    call WriteString
    jmp SelectWagerStart

SelectWager ENDP

;---------------------------------------
CheckAndDisplayFeedback PROC
; Checks for low balance and displays warning
; Checks for big wins and displays celebration
; Input: EAX = amount won/lost (positive for win, negative for loss)
;---------------------------------------
    push eax  ; Save win amount

    ; Check for big win (>= $100)
    cmp eax, 100
    jge ShowBigWin
    jmp CheckLowBalance

ShowBigWin:
    mov edx, OFFSET bigWinMsg
    call WriteString

CheckLowBalance:
    ; Check if balance <= $20
    cmp balance, 20
    jle ShowLowBalanceWarning
    jmp DisplayCurrentBalance

ShowLowBalanceWarning:
    mov edx, OFFSET lowBalanceWarning
    call WriteString

DisplayCurrentBalance:
    ; Display balance after game
    mov edx, OFFSET balanceAfterGame
    call WriteString
    mov eax, balance
    call WriteDec
    call Crlf

    pop eax  ; Restore win amount
    ret

CheckAndDisplayFeedback ENDP

;---------------------------------------
PlayAgainPrompt PROC
; Prompts user to play again
; Input: EDX = OFFSET of game name string
; Returns: EAX = 1 if play again, 0 if return to menu
;---------------------------------------
    push edx  ; Save game name pointer

    ; Display "Play [GameName] again? (Y/N): "
    mov edx, OFFSET playAgainMsg
    call WriteString

    pop edx  ; Get game name
    push edx  ; Save it again
    call WriteString

    mov edx, OFFSET againMsg
    call WriteString

    ; Read character
    call ReadChar
    call WriteChar
    call Crlf

    ; Check for Y/y
    cmp al, 'Y'
    je ReturnPlayAgain
    cmp al, 'y'
    je ReturnPlayAgain

    ; Return to menu
    pop edx  ; Clean stack
    mov eax, 0
    ret

ReturnPlayAgain:
    pop edx  ; Clean stack
    mov eax, 1
    ret

PlayAgainPrompt ENDP

;---------------------------------------
DisplayStatistics PROC
; Displays game statistics for all 6 games
; Shows wins, losses, and total games played
;---------------------------------------
    mov edx, OFFSET statsHeader
    call WriteString

    ; Blackjack stats
    mov edx, OFFSET bjStatsMsg
    call WriteString
    mov eax, bjWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, bjLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, bjWins
    add eax, bjLosses
    call WriteDec
    call Crlf

    ; Roulette stats
    mov edx, OFFSET rouletteStatsMsg
    call WriteString
    mov eax, rouletteWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, rouletteLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, rouletteWins
    add eax, rouletteLosses
    call WriteDec
    call Crlf

    ; Coin Flip stats
    mov edx, OFFSET coinStatsMsg
    call WriteString
    mov eax, coinWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, coinLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, coinWins
    add eax, coinLosses
    call WriteDec
    call Crlf

    ; Slots stats
    mov edx, OFFSET slotsStatsMsg
    call WriteString
    mov eax, slotsWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, slotsLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, slotsWins
    add eax, slotsLosses
    call WriteDec
    call Crlf

    ; Dice High/Low stats
    mov edx, OFFSET diceStatsMsg
    call WriteString
    mov eax, diceWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, diceLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, diceWins
    add eax, diceLosses
    call WriteDec
    call Crlf

    ; Keno stats
    mov edx, OFFSET kenoStatsMsg
    call WriteString
    mov eax, kenoWins
    call WriteDec
    mov edx, OFFSET lossesLabel
    call WriteString
    mov eax, kenoLosses
    call WriteDec
    mov edx, OFFSET totalLabel
    call WriteString
    mov eax, kenoWins
    add eax, kenoLosses
    call WriteDec
    call Crlf

    mov edx, OFFSET statsFooter
    call WriteString

    ret

DisplayStatistics ENDP

;---------------------------------------
SlotsAnimation PROC
; Creates spinning animation effect for slots
; Uses multiple iterations with delay
;---------------------------------------
    push ecx  ; Save registers

    mov ecx, 5  ; Number of animation frames

AnimationLoop:
    ; Display spinning frame 1
    mov edx, OFFSET spinFrame1
    call WriteString

    ; Delay
    mov eax, 100  ; 100ms delay
    call Delay

    ; Display spinning frame 2
    mov edx, OFFSET spinFrame2
    call WriteString

    ; Delay
    mov eax, 100
    call Delay

    loop AnimationLoop

    call Crlf  ; New line after animation

    pop ecx  ; Restore registers
    ret

SlotsAnimation ENDP

;---------------------------------------
ShowRulesIfRequested PROC
; Shows rules if user presses 'R' or 'r'
; Input: EDX = OFFSET of rules string
; Uses: EAX
;---------------------------------------
    push edx  ; Save rules string pointer

    ; Prompt for rules
    mov edx, OFFSET rulesPrompt
    call WriteString
    call ReadChar
    call WriteChar
    call Crlf
    call Crlf

    ; Check if 'R' or 'r'
    cmp al, 'R'
    je DisplayRules
    cmp al, 'r'
    je DisplayRules

    pop edx  ; Clean up stack
    ret

DisplayRules:
    pop edx  ; Get rules string pointer
    call WriteString

    ; Wait for key press
    mov edx, OFFSET pressKeyMsg
    call WriteString
    call ReadChar
    call Crlf
    ret

ShowRulesIfRequested ENDP

;---------------------------------------
Blackjack PROC
; Simple blackjack: player and dealer start with 2 cards
; Player can hit (get another card) or stand
; Cards are 1-11 in value
;---------------------------------------
    mov edx, OFFSET bjTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET bjRules
    call ShowRulesIfRequested

BlackjackStart:
    ; Initialize totals to 0
    mov playerTotal, 0
    mov dealerTotal, 0
    
    ; Deal first card to player
    mov edx, OFFSET youDrawMsg
    call WriteString
    mov eax, 11
    call RandomRange
    add eax, 1
    mov currentCard, eax
    call WriteDec
    call Crlf
    add playerTotal, eax
    
    ; Deal second card to player
    mov edx, OFFSET youDrawMsg
    call WriteString
    mov eax, 11
    call RandomRange
    add eax, 1
    mov currentCard, eax
    call WriteDec
    call Crlf
    add playerTotal, eax
    
    ; Show player total
    mov edx, OFFSET yourTotalMsg
    call WriteString
    mov eax, playerTotal
    call WriteDec
    call Crlf
    
    ; Deal first card to dealer (shown)
    mov edx, OFFSET dealerDrawsMsg
    call WriteString
    mov eax, 11
    call RandomRange
    add eax, 1
    mov currentCard, eax
    call WriteDec
    call Crlf
    add dealerTotal, eax
    
    ; Deal second card to dealer (hidden - we just add it)
    mov eax, 11
    call RandomRange
    add eax, 1
    add dealerTotal, eax
    
PlayerTurn:
    ; Check if bust
    cmp playerTotal, 21
    jg PlayerBust
    
    ; Hit or stand?
    mov edx, OFFSET hitStandMsg
    call WriteString
    call ReadInt
    mov choice, eax
    
    cmp choice, 1
    jne DealerTurn
    
    ; Hit: deal another card
    mov edx, OFFSET youDrawMsg
    call WriteString
    mov eax, 11
    call RandomRange
    add eax, 1
    mov currentCard, eax
    call WriteDec
    call Crlf
    add playerTotal, eax
    
    ; Show updated total
    mov edx, OFFSET yourTotalMsg
    call WriteString
    mov eax, playerTotal
    call WriteDec
    call Crlf
    
    jmp PlayerTurn
    
PlayerBust:
    inc bjLosses

    mov edx, OFFSET bustMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET bjTitle
    call PlayAgainPrompt
    cmp eax, 1
    je BlackjackStart
    ret
    
DealerTurn:
    mov edx, OFFSET dealerTurnMsg
    call WriteString
    
    ; Reveal dealer's hidden card by showing total
    mov edx, OFFSET dealerTotalMsg
    call WriteString
    mov eax, dealerTotal
    call WriteDec
    call Crlf
    
DealerHit:
    cmp dealerTotal, 17
    jge CompareHands
    
    ; Dealer hits
    mov edx, OFFSET dealerDrawsMsg
    call WriteString
    mov eax, 11
    call RandomRange
    add eax, 1
    mov currentCard, eax
    call WriteDec
    call Crlf
    add dealerTotal, eax
    
    ; Show dealer's new total
    mov edx, OFFSET dealerTotalMsg
    call WriteString
    mov eax, dealerTotal
    call WriteDec
    call Crlf
    
    jmp DealerHit
    
CompareHands:
    ; Check dealer bust
    cmp dealerTotal, 21
    jg PlayerWins
    
    ; Compare totals
    mov eax, playerTotal
    cmp eax, dealerTotal
    jg PlayerWins
    jl PlayerLoses
    
    ; Push
    mov edx, OFFSET pushMsg
    call WriteString

    ; No balance change, feedback with 0
    mov eax, 0
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET bjTitle
    call PlayAgainPrompt
    cmp eax, 1
    je BlackjackStart
    ret

PlayerWins:
    inc bjWins

    mov edx, OFFSET winMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET bjTitle
    call PlayAgainPrompt
    cmp eax, 1
    je BlackjackStart
    ret

PlayerLoses:
    inc bjLosses

    mov edx, OFFSET loseMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET bjTitle
    call PlayAgainPrompt
    cmp eax, 1
    je BlackjackStart
    ret
    
Blackjack ENDP

;---------------------------------------
Roulette PROC
; Roulette: pick specific number (0-36), even, or odd
; Ball lands on random 0-36
; Specific number match = win, even/odd match = win
;---------------------------------------
    mov edx, OFFSET rouletteTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET rouletteRules
    call ShowRulesIfRequested

RouletteStart:
    ; Get bet type
    mov edx, OFFSET betTypeMsg
    call WriteString
    call ReadInt
    
    ; Validate bet type (1, 2, or 3)
    cmp eax, 1
    jl InvalidPick
    cmp eax, 3
    jg InvalidPick
    
    mov betType, eax
    
    ; If specific number, get the number
    cmp betType, 1
    jne SpinWheel
    
    mov edx, OFFSET pickNumberMsg
    call WriteString
    call ReadInt
    
    ; Validate input (0-36)
    cmp eax, 0
    jl InvalidPick
    cmp eax, 36
    jg InvalidPick
    
    mov userPick, eax
    jmp SpinWheel
    
SpinWheel:
    ; Display bet type if even/odd
    cmp betType, 2
    jne CheckOddBet
    mov edx, OFFSET evenBetMsg
    call WriteString
    jmp DoSpin
    
CheckOddBet:
    cmp betType, 3
    jne DoSpin
    mov edx, OFFSET oddBetMsg
    call WriteString
    
DoSpin:
    ; Spin the wheel
    mov edx, OFFSET spinMsg
    call WriteString
    
    mov eax, 37
    call RandomRange
    mov ballNumber, eax
    
    ; Display result
    mov edx, OFFSET ballLandedMsg
    call WriteString
    mov eax, ballNumber
    call WriteDec
    call Crlf
    
    ; Check bet type and determine win
    cmp betType, 1
    je CheckSpecificNumber
    cmp betType, 2
    je CheckEven
    cmp betType, 3
    je CheckOdd
    
CheckSpecificNumber:
    mov eax, userPick
    cmp eax, ballNumber
    je RouletteNumberWin
    jmp RouletteLose

CheckEven:
    ; Check if even (divide by 2, check remainder)
    mov eax, ballNumber
    mov edx, 0
    mov ecx, 2
    div ecx
    cmp edx, 0
    je RouletteEvenOddWin
    jmp RouletteLose

CheckOdd:
    ; Check if odd (divide by 2, check remainder)
    mov eax, ballNumber
    mov edx, 0
    mov ecx, 2
    div ecx
    cmp edx, 1
    je RouletteEvenOddWin
    jmp RouletteLose

RouletteNumberWin:
    inc rouletteWins

    mov edx, OFFSET rouletteNumberWinMsg
    call WriteString
    mov eax, 100
    add balance, eax

    ; Big win feedback
    mov eax, 100
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET rouletteTitle
    call PlayAgainPrompt
    cmp eax, 1
    je RouletteStart
    ret

RouletteEvenOddWin:
    inc rouletteWins

    mov edx, OFFSET rouletteEvenOddWinMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET rouletteTitle
    call PlayAgainPrompt
    cmp eax, 1
    je RouletteStart
    ret

RouletteLose:
    inc rouletteLosses

    mov edx, OFFSET loseMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET rouletteTitle
    call PlayAgainPrompt
    cmp eax, 1
    je RouletteStart
    ret
    
InvalidPick:
    mov edx, OFFSET invalidMsg
    call WriteString
    ret
    
Roulette ENDP

;---------------------------------------
CoinFlip PROC
; Simple coin flip: pick heads (1) or tails (2)
; Coin flips randomly
; Match = win
;---------------------------------------
    mov edx, OFFSET coinFlipTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET coinFlipRules
    call ShowRulesIfRequested

CoinFlipStart:
    ; Get user's choice
    mov edx, OFFSET pickHeadsOrTails
    call WriteString
    call ReadInt
    
    ; Validate input (1 or 2)
    cmp eax, 1
    jl InvalidChoice
    cmp eax, 2
    jg InvalidChoice
    
    mov userPick, eax
    
    ; Flip the coin
    mov edx, OFFSET flippingMsg
    call WriteString
    
    mov eax, 2
    call RandomRange
    add eax, 1  ; Result is 1 or 2
    mov coinResult, eax
    
    ; Display result
    cmp coinResult, 1
    je ShowHeads
    
    mov edx, OFFSET tailsMsg
    call WriteString
    jmp CheckWin
    
ShowHeads:
    mov edx, OFFSET headsMsg
    call WriteString
    
CheckWin:
    ; Check if won
    mov eax, userPick
    cmp eax, coinResult
    je CoinWin

    ; Lost
    inc coinLosses

    mov edx, OFFSET loseMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET coinFlipTitle
    call PlayAgainPrompt
    cmp eax, 1
    je CoinFlipStart
    ret

CoinWin:
    inc coinWins

    mov edx, OFFSET winMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback with win amount
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET coinFlipTitle
    call PlayAgainPrompt
    cmp eax, 1
    je CoinFlipStart
    ret
    
InvalidChoice:
    mov edx, OFFSET invalidMsg
    call WriteString
    ret
    
CoinFlip ENDP

;---------------------------------------
Slots PROC
; Slot machine: 3 reels spin (1-7)
; All 3 match = jackpot (+$100)
; 2 match = small win (+$20)
; Otherwise = lose (-$20)
;---------------------------------------
    mov edx, OFFSET slotsTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET slotsRules
    call ShowRulesIfRequested

SlotsStart:
    mov edx, OFFSET spinningMsg
    call WriteString

    ; Add animation
    call SlotsAnimation

    ; Spin reel 1
    mov eax, 7
    call RandomRange
    add eax, 1
    mov reel1, eax
    
    ; Spin reel 2
    mov eax, 7
    call RandomRange
    add eax, 1
    mov reel2, eax
    
    ; Spin reel 3
    mov eax, 7
    call RandomRange
    add eax, 1
    mov reel3, eax
    
    ; Display reels
    mov al, '['
    call WriteChar
    mov al, ' '
    call WriteChar
    mov eax, reel1
    call WriteDec
    mov al, ' '
    call WriteChar
    mov al, ']'
    call WriteChar
    mov al, ' '
    call WriteChar
    
    mov al, '['
    call WriteChar
    mov al, ' '
    call WriteChar
    mov eax, reel2
    call WriteDec
    mov al, ' '
    call WriteChar
    mov al, ']'
    call WriteChar
    mov al, ' '
    call WriteChar
    
    mov al, '['
    call WriteChar
    mov al, ' '
    call WriteChar
    mov eax, reel3
    call WriteDec
    mov al, ' '
    call WriteChar
    mov al, ']'
    call WriteChar
    call Crlf
    
    ; Check for wins
    ; First check if all 3 match
    mov eax, reel1
    cmp eax, reel2
    jne CheckTwoMatch
    cmp eax, reel3
    jne CheckTwoMatch
    
    ; All 3 match - Jackpot!
    inc slotsWins

    mov edx, OFFSET jackpotMsg
    call WriteString
    mov eax, 100
    add balance, eax

    ; Feedback
    mov eax, 100
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET slotsTitle
    call PlayAgainPrompt
    cmp eax, 1
    je SlotsStart
    ret

CheckTwoMatch:
    ; Check if any 2 match
    mov eax, reel1
    cmp eax, reel2
    je TwoMatch

    mov eax, reel1
    cmp eax, reel3
    je TwoMatch

    mov eax, reel2
    cmp eax, reel3
    je TwoMatch

    ; No match
    inc slotsLosses

    mov edx, OFFSET noMatchMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET slotsTitle
    call PlayAgainPrompt
    cmp eax, 1
    je SlotsStart
    ret

TwoMatch:
    inc slotsWins

    mov edx, OFFSET twoMatchMsg
    call WriteString
    mov eax, 20
    add balance, eax

    ; Feedback
    mov eax, 20
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET slotsTitle
    call PlayAgainPrompt
    cmp eax, 1
    je SlotsStart
    ret
    
Slots ENDP

;---------------------------------------
DiceHighLow PROC
; User bets if dice sum will be >7 (HIGH) or <7 (LOW)
; Roll 2 dice (1-6 each), sum them
; Exactly 7 = house wins (-$20)
; Correct prediction = win $20, wrong = lose $20
;---------------------------------------
    ; Display title
    mov edx, OFFSET diceTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET diceRules
    call ShowRulesIfRequested

DiceHighLowStart:
    ; Get user's prediction (1=HIGH, 2=LOW)
    mov edx, OFFSET highLowPrompt
    call WriteString
    call ReadInt

    ; Validate input (1 or 2)
    cmp eax, 1
    jl InvalidDiceChoice
    cmp eax, 2
    jg InvalidDiceChoice

    mov highLowPick, eax

    ; Roll dice
    mov edx, OFFSET rollingDiceMsg
    call WriteString

    ; Roll dice 1 (1-6)
    mov eax, 6
    call RandomRange
    add eax, 1
    mov diceRoll1, eax

    ; Roll dice 2 (1-6)
    mov eax, 6
    call RandomRange
    add eax, 1
    mov diceRoll2, eax

    ; Calculate sum
    mov eax, diceRoll1
    add eax, diceRoll2
    mov diceSum, eax

    ; Display dice results
    mov edx, OFFSET dice1Msg
    call WriteString
    mov eax, diceRoll1
    call WriteDec
    call Crlf

    mov edx, OFFSET dice2Msg
    call WriteString
    mov eax, diceRoll2
    call WriteDec
    call Crlf

    mov edx, OFFSET diceSumMsg
    call WriteString
    mov eax, diceSum
    call WriteDec
    call Crlf

    ; Check for exactly 7 (house wins)
    cmp diceSum, 7
    je DiceHouseWins

    ; Check if HIGH bet (1)
    cmp highLowPick, 1
    je CheckHigh

    ; LOW bet (2) - must be <7
    cmp diceSum, 7
    jl DiceWin
    jmp DiceLose

CheckHigh:
    ; HIGH bet - must be >7
    cmp diceSum, 7
    jg DiceWin
    jmp DiceLose

DiceHouseWins:
    inc diceLosses

    mov edx, OFFSET houseWinsMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET diceTitle
    call PlayAgainPrompt
    cmp eax, 1
    je DiceHighLowStart
    ret

DiceWin:
    ; Display appropriate win message
    cmp highLowPick, 1
    je ShowHighWin

    inc diceWins

    mov edx, OFFSET lowWinMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET diceTitle
    call PlayAgainPrompt
    cmp eax, 1
    je DiceHighLowStart
    ret

ShowHighWin:
    inc diceWins

    mov edx, OFFSET highWinMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET diceTitle
    call PlayAgainPrompt
    cmp eax, 1
    je DiceHighLowStart
    ret

DiceLose:
    inc diceLosses

    mov edx, OFFSET loseMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET diceTitle
    call PlayAgainPrompt
    cmp eax, 1
    je DiceHighLowStart
    ret

InvalidDiceChoice:
    mov edx, OFFSET invalidMsg
    call WriteString
    ret

DiceHighLow ENDP

;---------------------------------------
Keno PROC
; Simplified Keno: pick 3 numbers (1-10)
; Draw 5 random numbers (1-10)
; Count matches: 3=$100, 2=$20, 1=$5, 0=-$20
;---------------------------------------
    ; Display title
    mov edx, OFFSET kenoTitle
    call WriteString

    ; Show rules if requested
    mov edx, OFFSET kenoRules
    call ShowRulesIfRequested

KenoStart:
    ; Get 3 numbers from user
    mov edx, OFFSET pickNum1Msg
    call WriteString
    call ReadInt

    ; Validate (1-10)
    cmp eax, 1
    jl InvalidKenoChoice
    cmp eax, 10
    jg InvalidKenoChoice
    mov kenoNum1, eax

    mov edx, OFFSET pickNum2Msg
    call WriteString
    call ReadInt

    cmp eax, 1
    jl InvalidKenoChoice
    cmp eax, 10
    jg InvalidKenoChoice
    mov kenoNum2, eax

    mov edx, OFFSET pickNum3Msg
    call WriteString
    call ReadInt

    cmp eax, 1
    jl InvalidKenoChoice
    cmp eax, 10
    jg InvalidKenoChoice
    mov kenoNum3, eax

    ; Draw 5 random numbers
    mov edx, OFFSET drawingMsg
    call WriteString

    mov eax, 10
    call RandomRange
    add eax, 1
    mov kenoDrawn1, eax

    mov eax, 10
    call RandomRange
    add eax, 1
    mov kenoDrawn2, eax

    mov eax, 10
    call RandomRange
    add eax, 1
    mov kenoDrawn3, eax

    mov eax, 10
    call RandomRange
    add eax, 1
    mov kenoDrawn4, eax

    mov eax, 10
    call RandomRange
    add eax, 1
    mov kenoDrawn5, eax

    ; Display drawn numbers
    mov edx, OFFSET drawnNumbersMsg
    call WriteString
    mov eax, kenoDrawn1
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoDrawn2
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoDrawn3
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoDrawn4
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoDrawn5
    call WriteDec
    call Crlf

    ; Display user's numbers
    mov edx, OFFSET yourNumbersMsg
    call WriteString
    mov eax, kenoNum1
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoNum2
    call WriteDec
    mov al, ' '
    call WriteChar
    mov eax, kenoNum3
    call WriteDec
    call Crlf

    ; Count matches
    mov kenoMatches, 0

    ; Check kenoNum1 against all drawn
    mov eax, kenoNum1
    cmp eax, kenoDrawn1
    je IncrementMatch1
    cmp eax, kenoDrawn2
    je IncrementMatch1
    cmp eax, kenoDrawn3
    je IncrementMatch1
    cmp eax, kenoDrawn4
    je IncrementMatch1
    cmp eax, kenoDrawn5
    je IncrementMatch1
    jmp CheckNum2

IncrementMatch1:
    inc kenoMatches

CheckNum2:
    ; Check kenoNum2 against all drawn
    mov eax, kenoNum2
    cmp eax, kenoDrawn1
    je IncrementMatch2
    cmp eax, kenoDrawn2
    je IncrementMatch2
    cmp eax, kenoDrawn3
    je IncrementMatch2
    cmp eax, kenoDrawn4
    je IncrementMatch2
    cmp eax, kenoDrawn5
    je IncrementMatch2
    jmp CheckNum3

IncrementMatch2:
    inc kenoMatches

CheckNum3:
    ; Check kenoNum3 against all drawn
    mov eax, kenoNum3
    cmp eax, kenoDrawn1
    je IncrementMatch3
    cmp eax, kenoDrawn2
    je IncrementMatch3
    cmp eax, kenoDrawn3
    je IncrementMatch3
    cmp eax, kenoDrawn4
    je IncrementMatch3
    cmp eax, kenoDrawn5
    je IncrementMatch3
    jmp DisplayMatches

IncrementMatch3:
    inc kenoMatches

DisplayMatches:
    ; Display match count
    mov edx, OFFSET matchesMsg
    call WriteString
    mov eax, kenoMatches
    call WriteDec
    call Crlf

    ; Determine payout based on matches
    cmp kenoMatches, 3
    je Keno3Match
    cmp kenoMatches, 2
    je Keno2Match
    cmp kenoMatches, 1
    je Keno1Match
    ; 0 matches falls through

Keno0Match:
    inc kenoLosses

    mov edx, OFFSET keno0MatchMsg
    call WriteString
    mov eax, wager
    sub balance, eax

    ; Feedback with negative amount
    mov eax, wager
    neg eax
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET kenoTitle
    call PlayAgainPrompt
    cmp eax, 1
    je KenoStart
    ret

Keno1Match:
    inc kenoWins

    mov edx, OFFSET keno1MatchMsg
    call WriteString
    mov eax, 5
    add balance, eax

    ; Feedback
    mov eax, 5
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET kenoTitle
    call PlayAgainPrompt
    cmp eax, 1
    je KenoStart
    ret

Keno2Match:
    inc kenoWins

    mov edx, OFFSET keno2MatchMsg
    call WriteString
    mov eax, wager
    add balance, eax

    ; Feedback
    mov eax, wager
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET kenoTitle
    call PlayAgainPrompt
    cmp eax, 1
    je KenoStart
    ret

Keno3Match:
    inc kenoWins

    mov edx, OFFSET keno3MatchMsg
    call WriteString
    mov eax, 100
    add balance, eax

    ; Big win feedback
    mov eax, 100
    call CheckAndDisplayFeedback

    ; Play again prompt
    mov edx, OFFSET kenoTitle
    call PlayAgainPrompt
    cmp eax, 1
    je KenoStart
    ret

InvalidKenoChoice:
    mov edx, OFFSET invalidMsg
    call WriteString
    ret

Keno ENDP

END main
