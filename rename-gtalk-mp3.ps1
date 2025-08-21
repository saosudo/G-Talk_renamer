param (
    [string]$drive,
    [string]$folder
)

function usage {
    Write-Host "Usage:"
    Write-Host "    .\rename-gtalk-mp3.ps1 -drive <drive> -folder <folder name>"
    Write-Host ""
    Write-Host "Example:"
    Write-Host "    .\rename-gtalk-mp3.ps1 -drive F -folder D231300541704"
}

function rename_files($drive, $folder) {
    $fileFilter = "*.mp3"
    $targetPath = "${drive}:\private\GMVRC\${folder}"

    if (-not (Test-Path $targetPath)) {
        Write-Error "Error: The specified path does not exist. Path: $targetPath"
        return
    }


    $files = Get-ChildItem -Path $targetPath -Filter $fileFilter -File
    if ($files.Count -eq 0) {
        Write-Host "No files found with the specified filter in: $targetPath"
        return
    }

    $number = 0

    foreach ($file in $files) {
        $formatted = "{0:D3}" -f $number
        $newFileName = "DS${formatted}.mp3"


        try {
            Rename-Item -Path $file.FullName -NewName $newFileName -ErrorAction Stop
            Write-Host "Renamed: $($file.Name) -> $($newFileName)"
            $number++
        }
        catch {
            Write-Error "Failed to rename $($file.Name). Error: $_"
        }
    }
}

if (-not $PSBoundParameters.ContainsKey("drive") -or -not $PSBoundParameters.ContainsKey("folder")) {
    usage
    exit 1
}
else {
    rename_files -drive $drive -folder $folder
}