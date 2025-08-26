# Final targeted fixes for remaining issues
$rootPath = "c:\Users\USER\Desktop\herico county"

# Target specific remaining issues
$targetedFixes = @{
    "sizVAg" = "sizing"
    "servVAg" = "serving"
    "receVAvVAg" = "receiving"
    "lVAes" = "lines"
    "lVAe" = "line"
    "onlVAe" = "online"
    "VAspections" = "inspections"
    "VAspectVAg" = "inspecting"
    "pVApoVAt" = "pinpoint"
    "VAlet" = "inlet"
    "VAlets" = "inlets"
    "outletVAg" = "outletting"
    "VAletVAg" = "inletting"
    "VAttake" = "intake"
    "VAttakes" = "intakes"
    "opVAnions" = "opinions"
    "begVAnVAg" = "beginning"
    "wVAnVAg" = "winning"
    "spVAnVAg" = "spinning"
    "VAner" = "inner"
    "VAners" = "inners"
    "VAkVAg" = "inking"
    "VAkages" = "inkages"
    "thVAkVAg" = "thinking"
    "drVAkVAg" = "drinking"
    "lVAkVAg" = "linking"
    "sVAkVAg" = "sinking"
    "VAtegrated" = "integrated"
    "VAtegration" = "integration"
    "VAtegratedVAg" = "integrating"
    "mVAi split" = "mini split"
    "mVAi splits" = "mini splits"
    "VAcreasVAg" = "increasing"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

Write-Host "Applying final targeted fixes to $($htmlFiles.Count) files..."

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply targeted fixes
    foreach ($fix in $targetedFixes.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($fix.Key), $fix.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Fixed: $($file.Name)"
    }
}

Write-Host "Completed final targeted fixes!"
