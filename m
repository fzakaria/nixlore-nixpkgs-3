From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc-8.0.2: remove unused fetchFilteredPatch function
Date: Tue, 24 Jan 2017 22:38:17 +0000
Message-ID: <22118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22118
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti, the `fetchFilteredPatch` function is only used in `ghc/8.0.1.nix` so we can remove it from `ghc/8.0.2.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22118
base-commit: 4a914f2f9f9b2784d2bf78ee3cd56a7fd4e44e93
