From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix nix-prefetch-git
Date: Mon, 18 Nov 2013 06:50:39 +0000
Message-ID: <1238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1238
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-prefect git script was broken when trying to parse certain
groups of submodules. This patch fixes the url detection for submodule
repositories to use the more reliable `git config` commands.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1238
base-commit: 50ee1b2498a2ab98cf5f9b92288f64ea0ed30819
