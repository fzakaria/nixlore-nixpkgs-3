From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages are installing "LICENSE" in /share/doc
Date: Fri, 16 Feb 2018 00:21:03 +0000
Message-ID: <35024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35024
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is causing me some issues with collisions. Basically Haskell stuff like that found in "haskellPackages" are installing a "LICENSE" file. Because all haskell packages have it they end up causing collisions in the profile.

This is happening on MacOS right now, at least.

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35024
