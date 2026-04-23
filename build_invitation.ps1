
$foto1b64 = (Get-Content "C:\xampp\htdocs\undanganDigital\foto1_b64.txt" -Raw).Trim()
$foto2b64 = (Get-Content "C:\xampp\htdocs\undanganDigital\foto2_b64.txt" -Raw).Trim()

$template = Get-Content "C:\xampp\htdocs\undanganDigital\invitation_template.html" -Raw -Encoding UTF8

$output = $template -replace "%%FOTO1_B64%%", $foto1b64
$output = $output -replace "%%FOTO2_B64%%", $foto2b64

[System.IO.File]::WriteAllText("C:\xampp\htdocs\undanganDigital\index.html", $output, [System.Text.Encoding]::UTF8)
Write-Output "Done! index.html created."
