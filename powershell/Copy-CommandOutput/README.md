
# Copy-CommandOutput

A small PowerShell utility that captures command output, displays it in the console, and copies the result to the Windows clipboard.

Designed for situations where command output needs to be shared, documented, or retained without manually selecting text from the console.

## Requirements

- Windows
- Windows PowerShell 5.1 or later
- Clipboard access through `Set-Clipboard`

No external modules are required.

## Installation

Download `Copy-CommandOutput.ps1` and save it to a local folder.

### Execution policy

If your PowerShell execution policy prevents loading the script, you can allow scripts to run under the `RemoteSigned` policy for the current session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

This change applies only to the current PowerShell process. It does not permanently change your system or user execution policy.

### Load the function

Dot-source the script to load the function into your current PowerShell session:

```powershell
. .\Copy-CommandOutput.ps1
```

## Usage

Pass a command or script block to the function:

```powershell
Copy-CommandOutput {
    Get-Service
}
```

Native executables work too:

```powershell
Copy-CommandOutput {
    git --version
}
```

Multiple commands can be grouped together:

```powershell
Copy-CommandOutput {
    Get-Date
    Get-Location
    Get-ChildItem
}
```

## Behaviour

The function:

1. Executes the supplied script block.
2. Captures output and redirected error-stream records.
3. Displays the captured output in the console.
4. Appends an exit-code value.
5. Copies the combined result to the clipboard.
6. Reports whether clipboard copying succeeded.

### Native executable exit codes

Native applications such as Git, Azure CLI and other command-line tools expose an exit code through `$LASTEXITCODE`.

The function resets `$global:LASTEXITCODE` to zero before execution and captures its value afterwards.

### PowerShell errors

PowerShell distinguishes between terminating and non-terminating errors.

- Terminating errors are caught and displayed in a separate error section.
- Non-terminating errors are captured as output, but do not necessarily change the reported exit code.

This means the reported exit code should not be treated as a complete assessment of every PowerShell error.

### Clipboard behaviour

Clipboard copying uses the built-in `Set-Clipboard` cmdlet.

If clipboard access fails, the function reports the failure in the console. The captured output remains available in the console.

## Limitations

- Intended for interactive Windows PowerShell sessions.
- The function does not independently interpret the success or failure of every command in a multi-command script block.
- Native executable exit codes reflect the last native command executed, not necessarily every command in the script block.
- Clipboard access may not be available in non-interactive sessions.

## Licence

MIT
