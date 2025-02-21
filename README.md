# Optimize-PSReadlineHistory

Optimize your PSReadline history file by removing duplicate entries and filtering out commands that do not meet a minimum length requirement. This script provides enhanced module management so that you can safely work on your history file—even when other PowerShell hosts are running.

**Original GitHub gist:** [Visit](https://gist.github.com/rkeithhill/4099bfd8420eed0e6dbc)  
**Original author:** [@rkeithhill](https://github.com/rkeithhill)  
**Rework by:** [@Bug-Finderr](https://github.com/Bug-Finderr)

## Installation

You can use the script in several ways:

### 1. Direct Invocation

Simply download the script and run it by specifying its full path.

**Example:**

```powershell
C:\Path\To\Optimize-PSReadlineHistory.ps1
```

### 2. Creating an Alias

Add an alias in your PowerShell profile so you can invoke the script by name.

**Steps:**

1. Open your PowerShell profile:

   ```powershell
   notepad $PROFILE
   ```

2. Add the following line (adjust the path as needed):

   ```powershell
   Set-Alias Optimize-PSReadlineHistory "C:\Path\To\Optimize-PSReadlineHistory.ps1"
   ```

3. Save the profile and reload it:

   ```powershell
   . $PROFILE
   ```

**Usage:**

```powershell
Optimize-PSReadlineHistory
```

### 3. Creating a Function

Define a function in your profile that calls the script.

**Steps:**

1. Open your PowerShell profile:

   ```powershell
   notepad $PROFILE
   ```

2. Add a function like:

   ```powershell
   function Optimize-PSReadlineHistory {
       & "C:\Path\To\Optimize-PSReadlineHistory.ps1" @Args
   }
   ```

3. Save the profile and reload it:

   ```powershell
   . $PROFILE
   ```

**Usage:**

```powershell
Optimize-PSReadlineHistory -MinimumCommandLength 3
```

### 4. Dot-Sourcing

Dot-source the script in your profile to load its functions into your session.

**Steps:**

1. Open your PowerShell profile:

   ```powershell
   notepad $PROFILE
   ```

2. Add the following line:

   ```powershell
   . "C:\Path\To\Optimize-PSReadlineHistory.ps1"
   ```

3. Save the profile and reload it:

   ```powershell
   . $PROFILE
   ```

**Usage:**

```powershell
Optimize-PSReadlineHistory -TrimLeadingWhitespace -WhatIf
```

## Usage Wiki

The script is invoked using the command `Optimize-PSReadlineHistory` along with several optional parameters. Below is a complete guide to the parameters and examples:

### Parameters

- **`-HistoryPath <string>`**
  Path to the PSReadline history file you want to optimize. If omitted, the script attempts to determine the history file path from the currently loaded PSReadline module.

- **`-MinimumCommandLength <int>`**
  Commands shorter than the specified length are removed. Default is `1`.

- **`-TrimLeadingWhitespace`**
  When specified, the script will trim leading whitespace from commands (or the first line of multiline commands).

- **`-SkipRunningPowerShellCheck`**
  When specified, the script skips the check for other running PowerShell hosts. Use this if you are operating on a copy of the history file or if you are a daring person.

- **`-WhatIf`**
  Standard PowerShell parameter to simulate the changes without actually modifying the file.

### Examples

1. **Basic Invocation**
   Optimize the current PSReadline history file:

   ```powershell
   Optimize-PSReadlineHistory
   ```

2. **Specifying a Custom History File Path**
   Optimize a history file located at a custom path:

   ```powershell
   Optimize-PSReadlineHistory -HistoryPath "C:\CustomPath\history.txt"
   ```

3. **Using Minimum Command Length**
   Remove commands shorter than 3 characters:

   ```powershell
   Optimize-PSReadlineHistory -MinimumCommandLength 3
   ```

4. **Trimming Leading Whitespace**
   Optimize while trimming leading whitespace:

   ```powershell
   Optimize-PSReadlineHistory -TrimLeadingWhitespace
   ```

5. **Simulating Changes with WhatIf**
   Preview the optimization without modifying the file:

   ```powershell
   Optimize-PSReadlineHistory -WhatIf
   ```

6. **Skipping the Running PowerShell Check**
   Optimize a copy of the history file without unloading the PSReadline module:

   ```powershell
   Optimize-PSReadlineHistory -SkipRunningPowerShellCheck
   ```

7. **Combining Multiple Options**
   Run the script with several options:

   ```powershell
   Optimize-PSReadlineHistory -SkipRunningPowerShellCheck -WhatIf -TrimLeadingWhitespace -MinimumCommandLength 4
   ```

### How It Works

- **Module Management:**
  When no custom `-HistoryPath` is provided, the script retrieves the history file path from the loaded PSReadline module. If the `-SkipRunningPowerShellCheck` flag is not used, the script attempts to unload the PSReadline module to avoid conflicts during optimization.

- **Multiline Command Handling:**
  The script handles multiline commands by detecting line continuations (using the backtick character) and combining them before processing.

- **Duplicate Removal and Filtering:**
  The history file is processed in reverse to ensure the most recent duplicate command is preserved. Commands that do not meet the `-MinimumCommandLength` are filtered out.

- **Progress Feedback:**
  Throughout the process, progress is reported via the `Write-Progress` cmdlet, providing status updates on the various stages of optimization.

## Contributing

Contributions, bug reports, and feature requests are welcome! Feel free to open issues or submit pull requests. Please adhere to the established coding style and include appropriate tests for any new functionality.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Additional Notes

- **Compatibility:**
  The script is designed for PowerShell and should work on Windows, with minor modifications it may also run on PowerShell Core for Linux/macOS.

- **Support:**
  If you encounter any issues, please file an issue on the GitHub repository.
