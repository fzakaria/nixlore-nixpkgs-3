From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update ipython-kernel, ghc-parser, ihaskell to latest versions
Date: Fri, 03 May 2019 00:36:46 +0000
Message-ID: <60825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60825
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

What's the process for including the latest `ghc-parser`, `ipython-kernel`, and `ihaskell` in `hackage-packages.nix`? AFAICT it involves editing `configuration-hackage2nix.yaml` but I'm not sure what edits to make. They're included in the latest Stackage `nightly` resolvers if that helps.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60825
