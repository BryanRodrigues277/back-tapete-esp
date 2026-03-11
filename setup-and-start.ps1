# Script de Configuração Automática
# Execute este script em um NOVO terminal PowerShell

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Configuração do Servidor Local" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar Node.js
Write-Host "1. Verificando instalação do Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    $npmVersion = npm --version
    Write-Host "   ✓ Node.js: $nodeVersion" -ForegroundColor Green
    Write-Host "   ✓ npm: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "   ✗ ERRO: Node.js não encontrado!" -ForegroundColor Red
    Write-Host ""
    Write-Host "   Por favor:" -ForegroundColor Yellow
    Write-Host "   1. Feche TODOS os terminais PowerShell" -ForegroundColor Yellow
    Write-Host "   2. Abra um NOVO terminal PowerShell" -ForegroundColor Yellow
    Write-Host "   3. Execute este script novamente" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "   Se o problema persistir, reinicie o computador." -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""

# Navegar para o diretório do projeto
Write-Host "2. Navegando para o diretório do projeto..." -ForegroundColor Yellow
Set-Location "c:\backs novos\backbailarinasbr"
Write-Host "   ✓ Diretório: $(Get-Location)" -ForegroundColor Green
Write-Host ""

# Verificar se node_modules existe
Write-Host "3. Verificando dependências..." -ForegroundColor Yellow
if (Test-Path "node_modules") {
    Write-Host "   ✓ Dependências já instaladas" -ForegroundColor Green
} else {
    Write-Host "   → Instalando dependências (isso pode levar alguns minutos)..." -ForegroundColor Yellow
    npm install
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✓ Dependências instaladas com sucesso!" -ForegroundColor Green
    } else {
        Write-Host "   ✗ ERRO ao instalar dependências" -ForegroundColor Red
        pause
        exit 1
    }
}

Write-Host ""

# Iniciar servidor
Write-Host "4. Iniciando servidor de desenvolvimento..." -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Servidor iniciando..." -ForegroundColor Green
Write-Host "  Acesse: http://localhost:5173" -ForegroundColor Green
Write-Host "  Pressione Ctrl+C para parar" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

npm run dev
