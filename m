From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Harden stdenv in two misc ways
Date: Fri, 07 Jul 2017 15:46:50 +0000
Message-ID: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a few easy things pulled out of https://github.com/NixOS/nixpkgs/pull/26805 . The one downside is that a fairly new system bash will be required for impure `nix-shell` to work with these "namerefs"---this affects MacOS last I checked.

###### Things done

Manually built part of the linux stdenv with the original PR.

---

CC @Dridus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27215
base-commit: 7e3a1a58cf8e5bf6cac5811493389953090f678a
