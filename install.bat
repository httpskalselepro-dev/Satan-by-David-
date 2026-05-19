@echo off
echo ============================================
echo  Satan Command Center — Installation
echo ============================================
echo.

echo [1/3] Installation des dependances npm...
call npm install
if %errorlevel% neq 0 (
    echo ERREUR: npm install a echoue.
    pause
    exit /b 1
)

echo.
echo [2/3] Creation du fichier .env.local...
if not exist .env.local (
    copy .env.local.example .env.local
    echo Fichier .env.local cree.
    echo.
    echo *** ACTION REQUISE ***
    echo Ouvre .env.local et remplis tes cles API :
    echo   HEYGEN_API_KEY=sk_V2_...
    echo   GEMINI_API_KEY=AIza...
    echo.
) else (
    echo .env.local existe deja, conserve.
)

echo [3/3] Verification Node.js...
node --version

echo.
echo ============================================
echo  Installation terminee !
echo  Lance l'app avec : npm run dev
echo  Puis ouvre : http://localhost:3000
echo ============================================
pause
