From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix PPSSPP with wrapQtApps #65399
Date: Wed, 13 Nov 2019 20:46:15 +0000
Message-ID: <73364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73364
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
PPSSPP was not starting (`qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""` error).

###### Things done
Use `mkDerivation` from arguments instead of `stdenv.mkDerivation`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73364
base-commit: f0f1e12a1caecb879077ec573fe52ea5e5c0191b
