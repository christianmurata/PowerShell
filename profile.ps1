oh-my-posh init pwsh --config 'C:\Users\christian\AppData\Local\Programs\oh-my-posh\themes\space.omp.json' | Invoke-Expression

# Import the Chocolatey Profile that contains the necessary code to enable
# tab-completions to function for `choco`.
# Be aware that if you are missing these lines from your profile, tab completion
# for `choco` will not function.
# See https://ch0.co/tab-completion for details.
$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path($ChocolateyProfile)) {
  Import-Module "$ChocolateyProfile"
}

# functions alias
function GitLog { git log }
function GitPull { git pull }
function GitPush { git push }
function GitStatus { git status }
function NpmStart { npm start }
function NpmInstall { npm install }

function GitCheckout {
  param ([string]$name)
  git checkout $name
}

function GitCheckoutAndCreate {
  param ([string]$name)
  git checkout -b $name master
}

function GitCommit {
  param ([string]$m)
  git checkout -m $m
}

function libpubproject {
  cd projects/behaviors-lib
  npm run deploy
  npm run update project
  cd ../ui-lib
  npm run deploy
  npm run update project
}

# alias
Set-Alias -Name gpl -Value GitPull
Set-Alias -Name gpp -Value GitPush
Set-Alias -Name glg -Value GitLog
Set-Alias -Name gs -Value GitStatus
Set-Alias -Name gb -Value GitCheckout
Set-Alias -Name gch -Value GitCheckoutAndCreate
Set-Alias -Name ns -Value NpmStart
Set-Alias -Name nis -Value NpmInstall

# path function
function GoToPath { cd C:\Path\To\Go }

# optional
Set-Alias -Name GoToPathAlias -Value GoToPath
