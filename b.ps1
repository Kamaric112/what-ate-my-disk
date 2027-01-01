$env:BLOOD_CC="$env:LOCALAPPDATA\Programs\LLVM-minimal\bin\clang.exe"
& "$env:LOCALAPPDATA\Programs\Blood\bin\blood.exe" @args
exit $LASTEXITCODE
