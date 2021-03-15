From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Mon, 15 Mar 2021 20:44:43 +0000
Message-ID: <69807.c799739251@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-799739251
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting 
```
BUILD SUCCESSFUL in 9m 48s
27 actionable tasks: 27 executed
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/la2swj7xp6z9qp49xm57mhvc6pbpqic4-bisq-desktop-deps
patching script interpreter paths in /nix/store/la2swj7xp6z9qp49xm57mhvc6pbpqic4-bisq-desktop-deps
checking for references to /build/ in /nix/store/la2swj7xp6z9qp49xm57mhvc6pbpqic4-bisq-desktop-deps...
hash mismatch in fixed-output derivation '/nix/store/88sc1p59vvrjx26fhp6jak07y1549zvp-bisq-desktop-deps':
  wanted: sha256:0z58kymzgrp6qhyfl8yqnw20glmdjv1wcysiidxv1acrghs6zwh0
  got:    sha256:122da0gkv94kdiz2j9drycdgp214l15lc94yxi4iwcn8djp8v435
error: build of '/nix/store/fh7rycx11ryam3xn700x71fdyarkb1ab-bisq-desktop-deps.drv' on 'ssh://nix-builder@brix.vpn' failed: hash mismatch in fixed-output derivation '/nix/store/88sc1p59vvrjx26fhp6jak07y1549zvp-bisq-desktop-deps':
```
when installing from scratch

trying again gives me a different hash, e.g.
```
hash mismatch in fixed-output derivation '/nix/store/z7fvsba5r4qn8mr8fcv8mapnlniy0kks-bisq-desktop-deps':
  wanted: sha256:0z58kymzgrp6qhyfl8yqnw20glmdjv1wcysiidxv1acrghs6zwh0
  got:    sha256:0xp5nqlxkdcqi9impqn56gnvq3icd2kzn76pwz1pbpqw9fvqrin0
```
