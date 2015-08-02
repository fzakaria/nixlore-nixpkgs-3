From: "octalsrc" <octalsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: structured-haskell-mode-1.0.20 fails to build
Date: Sun, 02 Aug 2015 23:12:11 +0000
Message-ID: <9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9092
X-GitHub-Login: octalsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building `haskellPackages.structured-haskell-mode` and `haskell.packages.ghc784.structured-haskell-mode` using both `nixos-rebuild` and `nix-env -i` and it fails.

Build log: http://pastebin.com/rhM6pAWN

`nixos-version`: 15.07pre66213.9d5508d (Dingo)

I've tried it on three different (x86-64) computers (running the same NixOS version), with and without any form of emacs installed, all with the same results

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9092
