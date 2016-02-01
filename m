From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] U-Boot: 2015.10 -> 2016.01, refactor & support some new boards
Date: Mon, 01 Feb 2016 09:23:23 +0000
Message-ID: <12742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12742
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new derivation style (using `callPackages`) has the benefit of removing stuff from `all-packages.nix` and making the actual definitions of the U-Boot builds more localized to the common build function. This also allows things like easily applying patches only to certain boards (Versatile, in this case) and making the tools build less hardcoded.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12742
base-commit: 535056cbd37ade213dca4557c0b790094a8ceb16
