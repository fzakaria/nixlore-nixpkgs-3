From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] SDL*: Fix on Darwin
Date: Wed, 29 Apr 2015 21:42:01 +0000
Message-ID: <7637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7637
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes all SDL and SDL2 libs on Darwin except SDL_mixer and SDL_stretch
(I ran out of energy before fixing those two).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7637
base-commit: 084d1143e63f86e585c1076538154f1335e06b2a
