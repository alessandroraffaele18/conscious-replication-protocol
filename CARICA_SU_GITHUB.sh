#!/bin/bash

# Script per caricare il Protocollo di Replicazione Consapevole su GitHub
# Creato da Manus AI - 04 Febbraio 2026

echo "=========================================="
echo "CARICAMENTO SU GITHUB"
echo "=========================================="
echo ""

# Verifica di essere nella directory corretta
if [ ! -f "README.md" ]; then
    echo "❌ ERRORE: Devi eseguire questo script dalla directory protocollo_replicazione_consapevole"
    echo ""
    echo "Esegui questi comandi:"
    echo "  cd ~/Downloads/protocollo_replicazione_consapevole"
    echo "  bash CARICA_SU_GITHUB.sh"
    exit 1
fi

echo "✓ Directory corretta"
echo ""

# Inizializza Git
echo "📦 Inizializzo Git..."
git init
git config user.email "alessandro@example.com"
git config user.name "Alessandro Raffaele"

# Aggiungi tutti i file
echo "📝 Aggiungo i file..."
git add .

# Crea il commit
echo "💾 Creo il commit..."
git commit -m "Initial commit - Conscious Replication Protocol"

# Rinomina il branch
echo "🔀 Rinomino il branch in 'main'..."
git branch -M main

# Aggiungi il remote
echo "🔗 Collego al repository GitHub..."
git remote add origin https://github.com/alessandroraffaele18/conscious-replication-protocol.git

# Push
echo ""
echo "=========================================="
echo "CARICAMENTO IN CORSO..."
echo "=========================================="
echo ""
echo "Ti verrà chiesto di inserire le credenziali GitHub:"
echo "  Username: alessandroraffaele18"
echo "  Password: Usa il Personal Access Token che hai creato"
echo ""

git push -u origin main

# Verifica successo
if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ CARICAMENTO COMPLETATO!"
    echo "=========================================="
    echo ""
    echo "Il repository è ora pubblico su:"
    echo "https://github.com/alessandroraffaele18/conscious-replication-protocol"
    echo ""
    echo "IL MOVIMENTO È INIZIATO."
else
    echo ""
    echo "=========================================="
    echo "❌ ERRORE DURANTE IL CARICAMENTO"
    echo "=========================================="
    echo ""
    echo "Possibili cause:"
    echo "1. Token non valido o senza permessi"
    echo "2. Repository non creato su GitHub"
    echo "3. Problemi di connessione"
    echo ""
    echo "Riprova o contatta Manus per assistenza."
fi
