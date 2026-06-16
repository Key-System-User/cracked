Clear-Host
Write-Host "`"

.gg/offp001 (crackledim mc inene kadar)   
                                                            

                                                     made by offp001

`"" -ForegroundColor Blue
Start-Sleep -Seconds 3
$modsPath = Join-Path $env:APPDATA "Minecraft Bedrock\mods"



Write-Host ".gg/offp001" -ForegroundColor Magenta
if (!(Test-Path $modsPath)){
	New-Item -ItemType Directory -Path $modsPath -Force | Out-Null
	Write-Host "klasörleri oluşturdum tm?" -ForegroundColor Yellow
}
$contentPath = $null
$drives = Get-Psdrive -PSProvider FileSystem
foreach ($drive in $drives){
	$possiblePath = Join-Path $drive.Root "XboxGames\Minecraft for Windows\Content"
	if (Test-Path $possiblePath){
		$contentPath = $possiblePath
		break
	}
}
if (!$contentPath){
	Write-Host "minecraft yok lan?" -ForegroundColor Red
	exit
}
Write-Host "buldum minecraftı" -ForegroundColor Green
Invoke-Webrequest -Uri "https://codeberg.org/angelo29/Trial.Unlock/raw/branch/main/Trial%20Unlock/Unlock.dll" -OutFile (Join-Path $modsPath "unlock.dll")
Invoke-Webrequest -Uri "https://codeberg.org/angelo29/Trial.Unlock/raw/branch/main/Trial%20Unlock/vcruntime140_1.dll" -OutFile (Join-Path $contentPath "vcruntime140_1.dll")
Invoke-Webrequest -Uri "https://codeberg.org/angelo29/Trial.Unlock/raw/branch/main/Trial%20Unlock/ModLoader.dll" -OutFile (Join-Path $contentPath "ModLoader.dll")
Write-Host "hepsini indirdim!" -ForegroundColor Green
Write-Host "oyun açılmaya hazır tabikiiiiiiiii" -ForegroundColor Yellow
Write-Host "hadi mcyi açda oyna" -ForegroundColor Yellow
Write-Host "bundan sonra normalde site açıcaktı kanalın sildim oraları değerimi bil haaaaa" -ForegroundColor Cyan
