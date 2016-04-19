From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell's generic builder needs support for "hardening"-related attributes
Date: Tue, 19 Apr 2016 12:01:45 +0000
Message-ID: <14820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14820
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hardened-stdenv` branch adds several attributes that we might need to set, i.e. https://github.com/NixOS/nixpkgs/commit/fd77c5c5a0daa0f1fd2cfa64085b9a27e40495f0. We'll also need support for them in `cabal2nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14820
