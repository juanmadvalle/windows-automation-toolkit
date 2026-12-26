Option Explicit
' Start the configured runner without opening a console. Preserve its exit code.
Dim args, shell, files, exe, runner, config, quote, command
Set args = WScript.Arguments
If args.Count <> 2 Then WScript.Quit 2
Set files = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
exe = args(0)
config = args(1)
runner = files.BuildPath(files.GetParentFolderName(WScript.ScriptFullName), "Run-DotFoldersTask.ps1")
quote = Chr(34)
' WScript.Shell.Run expands percent-delimited environment variables.
If InStr(exe & runner & config, "%") Or InStr(exe & runner & config, quote) Then WScript.Quit 2
If Not files.FileExists(exe) Or Not files.FileExists(runner) Or Not files.FileExists(config) Then WScript.Quit 3
command = quote & exe & quote & " -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -File " & quote & runner & quote & " -ConfigPath " & quote & config & quote
WScript.Quit shell.Run(command, 0, True)
