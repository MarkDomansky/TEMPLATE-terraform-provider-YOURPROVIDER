# Provider startup script (optional - delete this file if you don't need one).
#
# Runs once per terraform run, after the engine is configured (and after any
# remote session is opened), BEFORE the practitioner's startup_script.
# This is the place to authenticate and load modules, e.g.:
#
#   Import-Module ExchangeOnlineManagement
#   Connect-ExchangeOnline -CertificateFilePath $global:ProviderData.certificate_path `
#       -CertificatePassword (ConvertTo-SecureString $global:ProviderData.certificate_password -AsPlainText -Force) ...
#
# (certificate_thumbprint also exists, but thumbprint lookups use the Windows
# certificate store - certificate_path + certificate_password work everywhere.)
#
# Available context:
#   $global:ProviderData          - built-in provider args (server, username, password,
#                                   certificate_thumbprint, certificate_path, certificate_password, ...)
#   $global:ProviderData.Config   - YOUR custom attributes from provider/provider.tfps.json
#                                   (including any built-in pass-through name you redeclared there)
#
# Contract: do NOT declare a param block here. Unlike a CRUD script, a
# lifecycle script runs flat at the runspace scope (that is what lets it create
# globals that outlive the call), and the engine prepends its own param block -
# a second one would be a parse error. Take your inputs from
# $global:ProviderData instead.
#
# Also: do not write to the error stream (that fails provider startup) and pipe
# any unwanted cmdlet output to Out-Null. Globals you create here persist for
# every resource script because the PowerShell process is persistent.

$global:YourProviderState = @{
    default_directory = $global:ProviderData.Config.default_directory
}
