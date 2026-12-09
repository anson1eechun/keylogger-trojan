param([string]$PfxPass = "teaching")

# 自簽 Authenticode：產生代碼簽章憑證 -> 簽 WeChatSetup.exe -> 驗證
# 機制層面這就「簽了」；信任層面自簽憑證不在根憑證授權區內，SmartScreen 不買帳，見 README
$cert = New-SelfSignedCertificate -Type CodeSigningCert `
    -Subject "CN=SysUtility Research" `
    -CertStoreLocation Cert:\CurrentUser\My `
    -KeyExportPolicy Exportable -NotAfter (Get-Date).AddYears(3)

Export-PfxCertificate -Cert $cert -FilePath sysutility.pfx `
    -Password (ConvertTo-SecureString $PfxPass -AsPlainText -Force) | Out-Null

signtool sign /f sysutility.pfx /p $PfxPass `
    /t http://timestamp.digicert.com `
    /d "System Utility" dist\WeChatSetup.exe

signtool verify /pa /v dist\WeChatSetup.exe
