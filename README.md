# Satan Command Center 🎬

Dashboard YouTube automation complet : transcript → script Gemini → HeyGen → thumbnail → métadonnées.

## Installation rapide (Windows)

### 1. Prérequis
- Node.js 20+ → https://nodejs.org/
- Clé HeyGen → https://app.heygen.com/settings (API Keys)
- Clé Gemini → https://aistudio.google.com/apikey

### 2. Setup

```bat
cd satan-command-center
npm install
copy .env.local.example .env.local
```

Ouvre `.env.local` dans un éditeur et remplis :
```
HEYGEN_API_KEY=sk_V2_ta_vraie_cle
GEMINI_API_KEY=AIza_ta_vraie_cle
```

### 3. Lancer

```bat
npm run dev
```

Ouvre http://localhost:3000 dans ton navigateur.

---

## Utilisation

### Pipeline vidéo complet
1. Va dans **Video Factory**
2. Colle l'URL d'une vidéo YouTube concurrente
3. Clique "Charger mes avatars / voix" → sélectionne ton avatar et ta voix HeyGen
4. Renseigne le sujet et les points clés
5. Clique **Lancer le pipeline** → Gemini écrit le script, HeyGen reçoit la soumission
6. La vidéo est prête en 10–25 min (polling automatique en arrière-plan)

### Thumbnail
1. Va dans **Thumbnails**
2. Choisis le fournisseur (Gemini = face matching, Pollinations = gratuit)
3. Uploads ta photo de persona + références de style (pour Gemini)
4. Saisis le headline et le concept → génère

### Métadonnées
1. Va dans **Metadata**
2. Colle le script ou transcript
3. Gemini génère titre + tags + description en 1 clic
4. Copie chaque champ avec le bouton dédié → colle dans YouTube Studio

---

## Architecture

```
src/
├── app/
│   ├── api/
│   │   ├── heygen/
│   │   │   ├── transcript/  → youtube-transcript npm package
│   │   │   ├── generate/    → SSE stream : Gemini script + HeyGen submit
│   │   │   ├── status/      → polling HeyGen + liste vidéos
│   │   │   ├── assets/      → avatars & voix HeyGen
│   │   │   └── quota/       → quota restant
│   │   ├── thumbnail/
│   │   │   └── generate/    → Gemini image generation ou Pollinations
│   │   └── metadata/        → Gemini title/tags/description
│   └── dashboard/
│       ├── page.tsx         → Vue d'ensemble
│       ├── heygen/          → Video Factory
│       ├── thumbnail/       → Thumbnail Factory
│       ├── metadata/        → Metadata Factory
│       └── history/         → Historique
└── lib/
    ├── types.ts             → ProducedVideo interface
    ├── store.ts             → Store en mémoire (remplaçable par SQLite)
    └── splitter.ts          → Découpage en scènes HeyGen (max 4 800 chars)
```

---

## Troubleshooting Windows

| Problème | Solution |
|---|---|
| `CRYPT_E_NO_REVOCATION_CHECK` | Ajoute `--ssl-no-revoke` aux appels curl manuels |
| `Sign in to confirm you're not a bot` | L'app utilise `youtube-transcript` (pas yt-dlp) — contourne ce blocage |
| `String should have at most 5000 characters` | Le splitter gère ça automatiquement (max 4 800) |
| `MOVIO_PAYMENT_INSUFFICIENT_CREDIT` | Quota HeyGen épuisé — recharge et relance depuis l'historique |
| Quota Gemini dépassé | Attends le reset quotidien ou utilise Pollinations pour les thumbnails |

---

## Remplacer le store en mémoire par une vraie DB

Le store actuel (`src/lib/store.ts`) est en mémoire et repart à zéro à chaque redémarrage.
Pour persister les données, remplace-le par Prisma + SQLite :

```bash
npm install prisma @prisma/client
npx prisma init --datasource-provider sqlite
```

Puis adapte `store.ts` pour utiliser `prisma.video.*` à la place des tableaux.
