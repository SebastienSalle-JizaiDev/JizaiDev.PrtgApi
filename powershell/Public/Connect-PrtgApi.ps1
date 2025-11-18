function Connect-PrtgApi {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Server,

        [Parameter(Mandatory)]
        [string]$ApiToken,

        [Parameter()]
        [ValidateSet("Auto","V1","V2")]
        [string]$PreferredApi = "Auto"
    )

    $Global:PrtgApiConfig = @{
        Server       = $Server.TrimEnd('/')
        ApiToken     = $ApiToken
        PreferredApi = $PreferredApi
    }

    Write-Verbose "Connecté à PRTG sur $Server (API=$PreferredApi)"
}