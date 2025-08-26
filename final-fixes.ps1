# Final comprehensive fix script
$rootPath = "c:\Users\USER\Desktop\herico county"

# Additional fixes for remaining issues
$additionalFixes = @{
    "VAitial-scale" = "initial-scale"
    "Ductless Mini splits" = "Ductless Mini Splits"
    "VAitial" = "initial"
    "wVA" = "win"
    "cVAlVAg" = "ceiling"
    "servVAces" = "services"
    "offervAg" = "offering"
    "VAllVAois" = "Illinois"
    "thVAs" = "this"
    "evenvAgs" = "evenings"
    "mornVAgs" = "mornings"
    "seasonVAg" = "seasoning"
    "cleanVAg" = "cleaning"
    "VAspection" = "inspection"
    "VAspect" = "inspect"
    "VAcrease" = "increase"
    "VAcreases" = "increases"
    "VAstances" = "instances"
    "VAstance" = "instance"
    "maVAtaVAVAg" = "maintaining"
    "consVAg" = "consisting"
    "VAstallVAg" = "installing"
    "VAcludVAg" = "including"
    "comVAg" = "coming"
    "runnVAg" = "running"
    "provVAdVAg" = "providing"
    "VAventory" = "inventory"
    "VAcentive" = "incentive"
    "VAcentives" = "incentives"
    "applVAg" = "applying"
    "VAvestment" = "investment"
    "VAvestments" = "investments"
    "savVAgs" = "savings"
    "lVAVAg" = "lining"
    "comVA" = "coming"
    "condVAtionVAg" = "conditioning"
    "openvAg" = "opening"
    "closvAg" = "closing"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

Write-Host "Applying final comprehensive fixes to $($htmlFiles.Count) files..."

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply additional fixes
    foreach ($fix in $additionalFixes.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($fix.Key), $fix.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Fixed: $($file.Name)"
    }
}

Write-Host "Completed final comprehensive fixes!"
