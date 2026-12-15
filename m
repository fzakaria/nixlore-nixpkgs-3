From: "GooDAnDReaDY" <GooDAnDReaDY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voicedeck: init at 0.2.6
Date: Tue, 15 Dec 2026 13:50:29 +0000
Message-ID: <602780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602780
X-GitHub-Login: GooDAnDReaDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds VoiceDeck, a local-first voice-to-text desktop app for Windows and Linux, packaged from the upstream AppImage with appimageTools.wrapType2.

- Upstream: https://github.com/GooDAnDReaDY/VoiceDeck
- Tested in nixos/nix with callPackage: the derivation builds the wrapped launcher, desktop file and icon
- License: GPL-3.0-or-later

The package is installed from the official SHA-256 verified AppImage release; the AppImage bundles the Tauri application and native ASR libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602780
base-commit: e6af551ea4c3305446e02a1b23a2870885343e3e
