param([string]$Out = "$PSScriptRoot\out\Outside.exe", [string[]]$Extra, [string]$Kind = 'exe', [switch]$App, [string]$Icon = 'outside.ico')
# Builds with the C# compiler that is part of Windows.
#   the program:  .\make.ps1 -App -Kind winexe
#   a rehearsal:  .\make.ps1 -Out .\test\desk.exe -Extra .\test\Desk.cs     (Desk: pictures on a pretend desktop; Ear: the sounds; Sky: the moon)
$r = $PSScriptRoot; $csc = "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"; New-Item -ItemType Directory -Force "$r\out" | Out-Null
$src = @(Get-ChildItem "$r\src\*.cs" | Where-Object { $App -or $_.Name -ne 'Main.cs' } | ForEach-Object { $_.FullName }) + @($Extra | Where-Object { $_ }); $opt = @()
if ($App) { foreach ($f in @(Get-ChildItem "$r\src\*.cs") + @(Get-ChildItem "$r\test\*" -Include *.cs, *.ps1 -ErrorAction SilentlyContinue) + @(Get-ChildItem "$r\icons\*.ico") + @(Get-Item "$r\make.ps1")) { $opt += "/resource:$($f.FullName),$($f.FullName.Substring($r.Length + 1).Replace('\','/'))" }; if (Test-Path "$r\icons\$Icon") { $opt += "/win32icon:$r\icons\$Icon" } }
$o = & $csc /nologo /unsafe /optimize+ /nowarn:0649,0169,0414,0219,0168 /platform:x64 "/target:$Kind" "/out:$Out" /r:System.Drawing.dll /r:System.Windows.Forms.dll /r:System.Core.dll $opt $src; $code = $LASTEXITCODE; $o | Select-Object -First 25; if ($code -ne 0) { throw "does not compile" }