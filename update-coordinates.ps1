# PowerShell script for specific schema and coordinate updates
$rootPath = "c:\Users\USER\Desktop\herico county"

# Coordinate updates for schema.org structured data
$coordinateUpdates = @{
    '"latitude": 41.1306' = '"latitude": 37.5407'
    '"longitude": -85.1394' = '"longitude": -77.4360'  
    '"latitude": 41.2228' = '"latitude": 37.5407'
    '"longitude": -85.1694' = '"longitude": -77.4360'
}

# Address updates for schema
$addressUpdates = @{
    '"streetAddress": "12845 Coldwater Road"' = '"streetAddress": "4301 W Broad Street"'
    '"streetAddress": "15920 Lima Road"' = '"streetAddress": "4301 W Broad Street"'
    '"addressLocality": "Fort Wayne"' = '"addressLocality": "Richmond"'
    '"addressLocality": "Huntertown"' = '"addressLocality": "Richmond"'
    '"addressRegion": "IN"' = '"addressRegion": "VA"'
    '"postalCode": "46845"' = '"postalCode": "23230"'
    '"postalCode": "46748"' = '"postalCode": "23230"'
}

# Service area radius updates (keep generous for Virginia market)
$serviceAreaUpdates = @{
    '"geoRadius": "25000"' = '"geoRadius": "35000"'
    '"geoRadius": "50000"' = '"geoRadius": "50000"'
}

# Emergency banner updates  
$emergencyBannerUpdates = @{
    '🚨 24/7 Emergency HVAC Services Available in Huntertown, IN - Call 855-772-1650 🚨' = '🚨 24/7 Emergency HVAC Services Available in Henrico County, VA - Call 855-772-1650 🚨'
    '🚨 24/7 Emergency Installation Services Available - Call 855-772-1650 🚨' = '🚨 24/7 Emergency Installation Services Available in Henrico County, VA - Call 855-772-1650 🚨'
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

Write-Host "Applying specific geographic and schema updates to $($htmlFiles.Count) files..."

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply coordinate updates
    foreach ($update in $coordinateUpdates.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($update.Key), $update.Value
    }
    
    # Apply address updates  
    foreach ($update in $addressUpdates.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($update.Key), $update.Value
    }
    
    # Apply service area updates
    foreach ($update in $serviceAreaUpdates.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($update.Key), $update.Value  
    }
    
    # Apply emergency banner updates
    foreach ($update in $emergencyBannerUpdates.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($update.Key), $update.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Updated: $($file.Name)"
    }
}

Write-Host "Completed geographic and schema updates!"
