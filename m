From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 19:39:26 +0000
Message-ID: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Need to make sure this is okay with @lnl7 first, but this is the plist generator from nix-darwin. Hopefully there is no problem with upstreaming it to Nixpkgs.

@3noch has some improvements for it that are needed by reflex-platform. I want to work with him to get this included in Nixpkgs as soon as possible (https://github.com/LnL7/nix-darwin/pull/78 still needs 
some changes).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42669
base-commit: 6eb81b805b8050924ce4c2b3d7e933dc5891a186
