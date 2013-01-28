From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Minecraft
Date: Mon, 28 Jan 2013 02:00:36 +0000
Message-ID: <282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on pull request #281.

I've changed the minecraft wrapper script to use aoss, so the sound works more reliably. Please note that "aoss" detects whether ALSA is loaded, and if not, doesn't inject its LD_PRELOAD stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282
base-commit: 3b34b3610ef3d811cd03f937de366685160f68d5
