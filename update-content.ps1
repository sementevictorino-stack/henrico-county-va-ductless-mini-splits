# PowerShell script to update content from Indiana locations to Virginia locations
# This script replaces common location-based content across all HTML files

$rootPath = "c:\Users\USER\Desktop\herico county"

# Define location mappings from old to new
$locationMappings = @{
    "Huntertown, IN" = "Henrico County, VA"
    "Huntertown, Indiana" = "Henrico County, Virginia" 
    "Fort Wayne metropolitan area" = "Richmond metropolitan area"
    "Fort Wayne metro" = "Richmond metro"
    "northeastern Indiana" = "central Virginia"
    "Allen County" = "Henrico County"
    "Indiana" = "Virginia"
    "46748" = "23230"
    "46845" = "23294"
    "IN" = "VA"
    "continental climate" = "humid subtropical climate"
    "cold winters" = "mild to moderate winters"
    "sub-zero conditions" = "cooler conditions"
    "frigid winter months" = "cooler winter months"
    "Indiana's coldest months" = "Virginia's winter months"
    "Indiana's varied climate" = "Virginia's mild to moderate climate"
}

# City mappings for navigation and links
$cityMappings = @{
    "Fort Wayne" = "Richmond"
    "New Haven" = "Glen Allen" 
    "Woodburn" = "Short Pump"
    "Grabill" = "Tuckahoe"
    "Auburn" = "Mechanicsville"
    "Garrett" = "Innsbrook"
    "Butler" = "Sandston"
    "Waterloo" = "Lakeside"
    "Angola" = "Highland Springs"
    "Fremont" = "Midlothian"
    "Kendallville" = "Chester"
    "Ligonier" = "Bon Air"
    "Albion" = "Chesterfield"
    "Rome City" = "Ashland"
    "Avilla" = "Hanover"
    "Churubusco" = "Goochland"
    "Columbia City" = "Powhatan"
    "Huntertown" = "Henrico County"
    "Roanoke" = "Colonial Heights"
    "Monroeville" = "Hopewell"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

Write-Host "Found $($htmlFiles.Count) HTML files to update..."

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.FullName)"
    
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply location mappings
    foreach ($mapping in $locationMappings.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($mapping.Key), $mapping.Value
    }
    
    # Apply city mappings (be careful with word boundaries)
    foreach ($mapping in $cityMappings.GetEnumerator()) {
        # Replace city names in text content but preserve file paths
        $content = $content -replace "\b$([regex]::Escape($mapping.Key))\b(?!\-ductless)", $mapping.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Updated: $($file.Name)"
    } else {
        Write-Host "  No changes: $($file.Name)"
    }
}

Write-Host "Completed updating all HTML files!"
