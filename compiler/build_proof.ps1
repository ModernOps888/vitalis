$utf8 = [System.Text.UTF8Encoding]::new($false)
$out = @()

# 1. Lexer (skip tests/main at line 512+)
$lexer = Get-Content (Join-Path $PSScriptRoot "lexer.sl") -Encoding UTF8
$out += $lexer[0..510]
$out += ""

# 2. Parser (skip TK_ dups at 54-127, skip tests at 921+)
$parser = Get-Content (Join-Path $PSScriptRoot "parser.sl") -Encoding UTF8
$out += $parser[0..52]
$out += $parser[127..919]
$out += ""

# 3. Typechecker (all)
$tc = Get-Content (Join-Path $PSScriptRoot "typechecker.sl") -Encoding UTF8
$out += $tc
$out += ""

# 4. IR Gen (str_hash removed, all)
$irgen = Get-Content (Join-Path $PSScriptRoot "ir_gen.sl") -Encoding UTF8
$out += $irgen
$out += ""

# 5. X86 Emit (all)
$x86 = Get-Content (Join-Path $PSScriptRoot "x86_emit.sl") -Encoding UTF8
$out += $x86
$out += ""

# 6. RegAlloc (all)
$ra = Get-Content (Join-Path $PSScriptRoot "regalloc.sl") -Encoding UTF8
$out += $ra
$out += ""

# 7. PE Writer (all)
$pe = Get-Content (Join-Path $PSScriptRoot "pe_writer.sl") -Encoding UTF8
$out += $pe
$out += ""

# 8. Runtime (all)
$rt = Get-Content (Join-Path $PSScriptRoot "runtime.sl") -Encoding UTF8
$out += $rt
$out += ""

# 9. Integration (all)
$integ = Get-Content (Join-Path $PSScriptRoot "integration.sl") -Encoding UTF8
$out += $integ
$out += ""

# 10. Proof script (has its own main)
$proof = Get-Content $args[0] -Encoding UTF8
$out += $proof

Write-Host "Total lines: $($out.Count)"
$outpath = $args[1]
[System.IO.File]::WriteAllLines($outpath, $out, $utf8)
Write-Host "Written: $outpath"
