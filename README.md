# Optimize-PSReadlineHistory

Shrinks your PowerShell history file. It removes duplicate commands (keeping the latest copy, ignoring case on Windows), commands shorter than 5 characters and leading spaces, keeps multiline commands whole, and saves a `.bak` copy first.

```powershell
.\Optimize-PSReadlineHistory.ps1                                  # clean the current history
.\Optimize-PSReadlineHistory.ps1 -MinimumCommandLength 3          # keep commands of 3 or more characters
.\Optimize-PSReadlineHistory.ps1 -HistoryPath .\history.txt -WhatIf  # show the counts without changing anything
```

Other open shells keep working, but a command run in one of them during the cleanup may not be saved.

Based on [@rkeithhill's gist](https://gist.github.com/rkeithhill/4099bfd8420eed0e6dbc). MIT License.
