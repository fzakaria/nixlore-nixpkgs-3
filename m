From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wine: stable update and consolidation
Date: Thu, 04 Feb 2016 13:37:31 +0000
Message-ID: <12817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12817
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to bumping the wine stable version, this PR rearranges the source package definitions to be in one place `pkgs/misc/emulators/wine/sources.nix`.
This facilitates usage of the new prefetch feature in nix 1.11: `nix-prefetch-url pkgs/misc/emulators/wine/sources.nix -A stable`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12817
base-commit: 98b365386af245dde523a889809e5ef4208eada6
