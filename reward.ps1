Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Edge Path
$edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if (!(Test-Path $edgePath)) {
    $edgePath = "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
}

# Word list (replace with your full 150 words)
$wordList = @(
"apple","banana","technology","mountain","ocean","finance","health","science","music","travel",
"computer","keyboard","monitor","internet","browser","cloud","server","database","network","security",
"software","hardware","automation","robot","artificial","intelligence","machine","learning","python","powershell",
"java","coding","developer","engineer","system","application","mobile","desktop","website","digital",
"marketing","analytics","strategy","business","startup","innovation","design","creative","product","management",
"leader","teamwork","communication","growth","success","future","vision","goal","focus","performance",
"energy","solar","wind","climate","environment","nature","forest","river","desert","island",
"galaxy","planet","universe","astronomy","physics","chemistry","biology","mathematics","algebra","geometry",
"history","culture","language","education","school","college","university","research","knowledge","wisdom",
"fitness","exercise","yoga","meditation","nutrition","wellness","doctor","medicine","hospital","care",
"traveling","adventure","journey","destination","airport","hotel","beach","resort","ticket","passport",
"finance","investment","banking","trading","market","economy","crypto","bitcoin","blockchain","wallet",
"music","guitar","piano","drums","concert","festival","movie","cinema","actor","director",
"photography","camera","editing","graphics","animation","gaming","console","virtual","reality","innovation",
"city","village","country","nation","global","community","society","technology","future","progress"
)

# Function: Random mouse movement
function Move-RandomMouse {
    $screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
    $x = Get-Random -Minimum 100 -Maximum ($screen.Width - 100)
    $y = Get-Random -Minimum 100 -Maximum ($screen.Height - 100)
    [System.Windows.Forms.Cursor]::Position = New-Object System.Drawing.Point($x,$y)
}

# Function: Type like human
function Type-Human($text) {
    foreach ($char in $text.ToCharArray()) {
        [System.Windows.Forms.SendKeys]::SendWait($char)
        Start-Sleep -Milliseconds (Get-Random -Minimum 80 -Maximum 250)
    }
}

foreach ($word in $wordList) {

    # Open blank tab
    Start-Process $edgePath
    Start-Sleep -Seconds 3

    # Focus address bar (Ctrl + L)
    [System.Windows.Forms.SendKeys]::SendWait("^l")
    Start-Sleep -Milliseconds 500

    # Type search query slowly
    Type-Human $word

    Start-Sleep -Milliseconds (Get-Random -Minimum 400 -Maximum 900)

    # Press Enter
    [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")

    # Wait for results to load
    Start-Sleep -Seconds (Get-Random -Minimum 4 -Maximum 7)

    # Simulate scrolling
    $scrollCount = Get-Random -Minimum 5 -Maximum 15
    for ($i=0; $i -lt $scrollCount; $i++) {
        [System.Windows.Forms.SendKeys]::SendWait("{PGDN}")
        Start-Sleep -Milliseconds (Get-Random -Minimum 800 -Maximum 1500)
        Move-RandomMouse
    }

    # Stay on page (reading time)
    Start-Sleep -Seconds (Get-Random -Minimum 5 -Maximum 12)

    # Close tab (Ctrl + W)
    [System.Windows.Forms.SendKeys]::SendWait("^w")

    # Random delay before next search
    Start-Sleep -Seconds (Get-Random -Minimum 3 -Maximum 8)
}

Write-Host "Completed human-like browsing."