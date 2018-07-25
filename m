From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Wed, 25 Jul 2018 20:43:10 +0000
Message-ID: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 095fe5b43def40279a243e663c662b02caac5318.

Pointless renames considered harmful. All they do is force people to spend extra work updating their configs for no benefit, and hinder the ability to switch between unstable and stable versions of NixOS.
    
Like, what was the value of having the "nixos." there? I mean, by definition anything in a NixOS module has something to do with NixOS...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44107
base-commit: 8d630b308752dbdb8b746d2ae986b7c388dd8ac3
