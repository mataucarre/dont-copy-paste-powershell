function Step($t) {
    Write-Host "[*] $t" -ForegroundColor Cyan
    Start-Sleep -Milliseconds 350
}

Clear-Host

# Etapes
Step "Initialisation..."
Start-Sleep -Seconds 1
Step "Connexion cible..."
Start-Sleep -Seconds 1
Step "Elevation de privileges..."
Start-Sleep -Seconds 1
Step "Acces obtenu."
Start-Sleep -Seconds 1
Step "Analyse des mots de passe..."
Start-Sleep -Seconds 2

# Progression SANS encart bleu PowerShell
for ($i = 0; $i -le 100; $i++) {
    Write-Host "Extraction des mots de passe : $i%" -ForegroundColor Green
    Start-Sleep -Milliseconds 20
    Clear-Host
}

Step "Injection du payload..."
Step "Nettoyage..."
Step "Operation terminee."

Write-Host ">>> Hack confirme ! <<<" -ForegroundColor Red -BackgroundColor Black
Start-Sleep -Seconds 1

# --------------------------
# Changement du fond d'ecran
# --------------------------

$imageUrl = "https://mataucarre.fr/yt/wallpaper.png"
$imagePath = "$env:TEMP\wallpaper.jpg"
Invoke-WebRequest -Uri $imageUrl -OutFile $imagePath

if (-not ([System.Management.Automation.PSTypeName]'Wallpaper').Type) {
    Add-Type @"
using System.Runtime.InteropServices;
public class Wallpaper {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(int u, int v, string s, int w);
}
"@
}

[Wallpaper]::SystemParametersInfo(20, 0, $imagePath, 1 -bor 2)

# Nettoyage visuel
Start-Sleep -Milliseconds 200
Clear-Host
[Console]::Clear()

# ASCII Skull sécurisé
$skull = @'
   _                   _
 _( )                 ( )_
(_, |      __ __      | ,_)
   '\    /  ^  \    /'/
    '\'\,/\      \,/'/'
      '\| []   [] |/'
        (_  /^\  _)
          \  ~  /
          /HHHHH\
        /'/{^^^}\'\
    _,/'/'  ^^^  '\'\,_
   (_, |           | ,_)
     (_)           (_)
'@

Write-Host "`n$skull`n" -ForegroundColor Red

Start-Sleep -Seconds 2

Write-Host "Systeme compromis." -ForegroundColor Red
Write-Host "Hack confirme !" -ForegroundColor Red
