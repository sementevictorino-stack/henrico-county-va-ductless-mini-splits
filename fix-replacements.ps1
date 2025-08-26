# PowerShell script to fix over-replacement issues
$rootPath = "c:\Users\USER\Desktop\herico county"

# Fix over-replacements caused by global IN->VA replacement
$fixes = @{
    "mVAi split" = "mini split"
    "mVAi splits" = "mini splits" 
    "ductless mVAi" = "ductless mini"
    "Ductless Mini" = "Ductless Mini"
    "VAstall" = "install"
    "VAstallation" = "installation"
    "VAstalling" = "installing"
    "maVAtenance" = "maintenance"
    "maVAtaVA" = "maintain"
    "maVAtaVAing" = "maintaining"
    "conditionVAg" = "conditioning"
    "heatVAg" = "heating"
    "coolVAg" = "cooling"
    "servVAg" = "serving"
    "lVAk" = "link"
    "wVAdow" = "window"
    "LocalBusVAess" = "LocalBusiness"
    "GeoCoordVAates" = "GeoCoordinates"
    "OpenVAgHours" = "OpeningHours"
    "buildVAg" = "building"
    "VAcludVAg" = "including"
    "operatVAg" = "operating"
    "begVAVAg" = "beginning"
    "remaVAVAg" = "remaining"
    "contVAue" = "continue"
    "contVAuous" = "continuous"
    "contVAuously" = "continuously"
    "VA Virginia" = "in Virginia"
    "VA the" = "in the"
    "filtratVAg" = "filtrating"
    "VAcreasVAg" = "increasing"
    "VAcreasVAgly" = "increasingly"
    "VAstallVAg" = "installing"
    "VAside" = "inside"
    "VAlet" = "inlet"
    "VAput" = "input"
    "VAtake" = "intake"
    "wVAtVAg" = "winting"
    "lVAVAg" = "lining"
    "lVAe" = "line"
    "lVAes" = "lines"
    "onlVAe" = "online"
    "VA Richmond" = "in Richmond"
    "spVA" = "spin"
    "begVA" = "begin"
    "VA central" = "in central"
    "termVAal" = "terminal"
    "VAterior" = "interior"
    "eVAergy" = "energy"
    "clVAic" = "clinic"
    "admVAistrative" = "administrative"
    "provVAcial" = "provincial"
    "VA Henrico" = "in Henrico"
    "provVAce" = "province"
    "facVAg" = "facing"
    "machVAe" = "machine"
    "machVAery" = "machinery"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

Write-Host "Fixing over-replacement issues in $($htmlFiles.Count) files..."

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply fixes
    foreach ($fix in $fixes.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($fix.Key), $fix.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Fixed: $($file.Name)"
    }
}

Write-Host "Completed fixing over-replacement issues!"
