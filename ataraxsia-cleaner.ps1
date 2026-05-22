Requires -Version 5.1

function Show-Banner {
    $duckArt = @"
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣀⣀⣀⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢀⣠⣴⣶⣿⣿⣿⣿⣿⣿⡿⠿⠿⠿⠿⠿⠷⠶⢤⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠘⣿⣿⣿⡿⠟⠋⠉⠀⠀⠀⠀⣠⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠘⣿⡅⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠈⢿⣆⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠙⣷⣄⠀⣴⣿⣿⣿⣿⣿⣿⠿⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⢻⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⡿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣇⠘⢿⣄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀⠈⢻⣆⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⠀⠉⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀
"@

    Write-Host $duckArt -ForegroundColor Cyan
    Write-Host ""
    Write-Host "                    Made by " -NoNewline
    Write-Host "zedoon (aka Yaz) " -NoNewline -ForegroundColor White
    Write-Host "@" -NoNewline -ForegroundColor Blue
    Write-Host " Mars MC SS team " -NoNewline -ForegroundColor Yellow
    Write-Host "&" -NoNewline -ForegroundColor Blue
    Write-Host " RL forensics" -ForegroundColor Red
    Write-Host ""
    Write-Host "                    Ataraxsia Cleaner - Doomsday Remover v1.0" -ForegroundColor Magenta
    Write-Host ""
}

function Test-Administrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Global debug flag
$script:DebugMode = $false

function Get-PrefetchVersion {
    param([byte[]]$data)
    
    if ($data.Length -lt 8) { return 0 }
    
    $sig = [System.Text.Encoding]::ASCII.GetString($data, 4, 4)
    if ($sig -ne "SCCA") { return 0 }
    
    $version = [BitConverter]::ToUInt32($data, 0)
    return $version
}

function Get-SystemIndexes {
    param([string]$FilePath)
    
    try {
        $data = [System.IO.File]::ReadAllBytes($FilePath)
        
        $version = Get-PrefetchVersion -data $data
        
        $stringsOffset = 0
        $stringsSize = 0
        
        switch ($version) {
            17 { $stringsOffset = [BitConverter]::ToUInt32($data, 100); $stringsSize = [BitConverter]::ToUInt32($data, 104) }
            23 { $stringsOffset = [BitConverter]::ToUInt32($data, 100); $stringsSize = [BitConverter]::ToUInt32($data, 104) }
            26 { $stringsOffset = [BitConverter]::ToUInt32($data, 100); $stringsSize = [BitConverter]::ToUInt32($data, 104) }
            30 { $stringsOffset = [BitConverter]::ToUInt32($data, 100); $stringsSize = [BitConverter]::ToUInt32($data, 104) }
            31 { $stringsOffset = [BitConverter]::ToUInt32($data, 100); $stringsSize = [BitConverter]::ToUInt32($data, 104) }
            default { return @() }
        }
        
        if ($stringsOffset -eq 0 -or $stringsSize -eq 0) { return @() }
        if ($stringsOffset -ge $data.Length -or ($stringsOffset + $stringsSize) -gt $data.Length) { return @() }
        
        $filenames = @()
        $pos = $stringsOffset
        $endPos = $stringsOffset + $stringsSize
        
        while ($pos -lt $endPos -and $pos -lt $data.Length - 2) {
            $nullPos = $pos
            while ($nullPos -lt $data.Length - 1) {
                if ($data[$nullPos] -eq 0 -and $data[$nullPos + 1] -eq 0) {
                    break
                }
                $nullPos += 2
            }
            
            if ($nullPos -gt $pos) {
                $strLen = $nullPos - $pos
                if ($strLen -gt 0 -and $strLen -lt 2048) {
                    try {
                        $filename = [System.Text.Encoding]::Unicode.GetString($data, $pos, $strLen)
                        if ($filename.Length -gt 0) {
                            $filenames += $filename
                        }
                    }
                    catch { }
                }
            }
            
            $pos = $nullPos + 2
            if ($filenames.Count -gt 1000) { break }
        }
        
        return $filenames
    }
    catch {
        return @()
    }
}

function Find-DoomsdayFiles {
    $foundFiles = @()
    
    Write-Host "[*] Scanning Prefetch files..." -ForegroundColor Cyan
    
    $prefetchPath = "C:\Windows\Prefetch"
    
    if (-not (Test-Path $prefetchPath)) {
        Write-Host "[!] Prefetch directory not found" -ForegroundColor Yellow
        return $foundFiles
    }
    
    $javaFiles = Get-ChildItem -Path $prefetchPath -Filter "JAVA*.EXE-*.pf" -ErrorAction SilentlyContinue
    
    if ($javaFiles.Count -eq 0) {
        Write-Host "[!] No JAVA prefetch files found" -ForegroundColor Yellow
        return $foundFiles
    }
    
    Write-Host "[+] Found $($javaFiles.Count) JAVA prefetch file(s)" -ForegroundColor Green
    Write-Host ""
    
    $allJarPaths = @()
    
    foreach ($sysFile in $javaFiles) {
        Write-Host "[*] Processing: $($sysFile.Name)" -ForegroundColor Gray
        $indexes = Get-SystemIndexes -FilePath $sysFile.FullName
        
        foreach ($index in $indexes) {
            if ($index -match '\\VOLUME\{[^\}]+\}\\(.*)$') {
                $relativePath = $Matches[1]
                if ($relativePath -match '\.(jar|exe)$' -and $relativePath -notlike '*\Windows\*' -and $relativePath -notlike '*\Program Files\*') {
                    $assumedPath = "C:\$relativePath"
                    $allJarPaths += $assumedPath
                }
            }
            elseif ($index -match '\.(jar|exe)$' -and $index -notlike '*\Windows\*' -and $index -notlike '*\Program Files\*') {
                $allJarPaths += $index
            }
        }
    }
    
    $uniquePaths = $allJarPaths | Select-Object -Unique
    
    Write-Host ""
    Write-Host "[*] Checking for actual files..." -ForegroundColor Cyan
    
    foreach ($path in $uniquePaths) {
        if (Test-Path $path -PathType Leaf) {
            $size = (Get-Item $path).Length
            if ($size -ge 200KB -and $size -le 15MB) {
                Write-Host "  [+] Found: $path" -ForegroundColor Yellow
                $foundFiles += $path
            }
        }
    }
    
    return $foundFiles
}

function Clean-DoomsdayFiles {
    param([string[]]$Files)
    
    if ($Files.Count -eq 0) {
        Write-Host "[!] No Doomsday Client files found to clean" -ForegroundColor Yellow
        return $false
    }
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "ATARAXSIA CLEANER - DOOMSDAY REMOVER" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    
    Write-Host "The following files will be DELETED:" -ForegroundColor Red
    Write-Host ""
    
    foreach ($file in $Files) {
        Write-Host "  • $file" -ForegroundColor White
        $size = [math]::Round((Get-Item $file).Length / 1MB, 2)
        Write-Host "    Size: $size MB" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "WARNING: This action is IRREVERSIBLE!" -ForegroundColor Red
    Write-Host ""
    
    $confirm = Read-Host "Type 'DELETE' to confirm removal"
    
    if ($confirm -ne "DELETE") {
        Write-Host "[!] Operation cancelled" -ForegroundColor Yellow
        return $false
    }
    
    Write-Host ""
    Write-Host "[*] Removing Doomsday Client files..." -ForegroundColor Cyan
    Write-Host ""
    
    $deletedCount = 0
    $failedCount = 0
    
    foreach ($file in $Files) {
        try {
            # Try to stop any running Java process that might be using the file
            Get-Process -Name "java" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
            Start-Sleep -Seconds 1
            
            # Remove read-only attribute if present
            if (Test-Path $file) {
                Set-ItemProperty -Path $file -Name IsReadOnly -Value $false -ErrorAction SilentlyContinue
                
                # Delete the file
                Remove-Item -Path $file -Force -ErrorAction Stop
                Write-Host "  [✓] Deleted: $(Split-Path $file -Leaf)" -ForegroundColor Green
                $deletedCount++
            }
            else {
                Write-Host "  [✗] Already deleted: $(Split-Path $file -Leaf)" -ForegroundColor Gray
            }
        }
        catch {
            Write-Host "  [✗] Failed: $(Split-Path $file -Leaf) - $_" -ForegroundColor Red
            $failedCount++
        }
    }
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "CLEANUP COMPLETE" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Successfully deleted: $deletedCount" -ForegroundColor Green
    Write-Host "Failed to delete: $failedCount" -ForegroundColor Red
    Write-Host ""
    
    if ($deletedCount -gt 0) {
        Write-Host "[*] Cleaning Prefetch files..." -ForegroundColor Cyan
        
        $prefetchFiles = Get-ChildItem "C:\Windows\Prefetch" -Filter "JAVA*.EXE-*.pf" -ErrorAction SilentlyContinue
        
        foreach ($pf in $prefetchFiles) {
            try {
                Remove-Item -Path $pf.FullName -Force -ErrorAction SilentlyContinue
                Write-Host "  [✓] Removed: $($pf.Name)" -ForegroundColor Green
            }
            catch {
                Write-Host "  [✗] Failed to remove: $($pf.Name)" -ForegroundColor Red
            }
        }
        
        Write-Host ""
        Write-Host "[*] Clearing Java cache (if exists)..." -ForegroundColor Cyan
        
        $javaCachePaths = @(
            "$env:LOCALAPPDATA\Sun\Java\Deployment\cache",
            "$env:APPDATA\Sun\Java\Deployment\cache",
            "$env:USERPROFILE\.java\cache"
        )
        
        foreach ($cachePath in $javaCachePaths) {
            if (Test-Path $cachePath) {
                try {
                    Remove-Item -Path "$cachePath\*" -Recurse -Force -ErrorAction SilentlyContinue
                    Write-Host "  [✓] Cleared: $cachePath" -ForegroundColor Green
                }
                catch {
                    Write-Host "  [✗] Failed to clear: $cachePath" -ForegroundColor Red
                }
            }
        }
        
        Write-Host ""
        Write-Host "[✓] Doomsday Client successfully removed from system!" -ForegroundColor Green
        Write-Host ""
        Write-Host "RECOMMENDATION: Restart your computer to complete cleanup" -ForegroundColor Yellow
        Write-Host "              : Run full antivirus scan for complete safety" -ForegroundColor Yellow
    }
    
    return ($failedCount -eq 0)
}

function Start-AtaraxsiaClean {
    param([switch]$Debug)
    
    $script:DebugMode = $Debug
    
    Show-Banner
    
    if (-not (Test-Administrator)) {
        Write-Host ""
        Write-Host "ERROR: " -ForegroundColor Red -NoNewline
        Write-Host "Administrator privileges required!"
        Write-Host ""
        Write-Host "Please run PowerShell as Administrator!" -ForegroundColor Yellow
        Write-Host ""
        return
    }
    
    Write-Host "[*] Windows Version: $([System.Environment]::OSVersion.Version)" -ForegroundColor Cyan
    Write-Host ""
    
    $doomsdayFiles = Find-DoomsdayFiles
    
    if ($doomsdayFiles.Count -eq 0) {
        Write-Host ""
        Write-Host "[✓] No Doomsday Client files found on this system" -ForegroundColor Green
        Write-Host "[*] System appears to be clean" -ForegroundColor Cyan
        Write-Host "[*] Ataraxsia Cleaner operation completed" -ForegroundColor Cyan
        return
    }
    
    Clean-DoomsdayFiles -Files $doomsdayFiles
}

# Run the cleaner
Start-AtaraxsiaClean
