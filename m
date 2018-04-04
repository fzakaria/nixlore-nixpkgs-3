From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 13:05:31 +0000
Message-ID: <38365.c378592669@nixpkgs.nixlore.dev>
In-Reply-To: <38365@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#issuecomment-378592669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38365&attempt_id=51d2eebd-1b24-452e-9eae-9c5b9f1d3d85)

Attempted: gambit, gambit-unstable, gerbil-unstable

The following builds were skipped because they don't evaluate on x86_64-linux: garbil

Partial log (click to expand)
```
shrinking /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03/lib/gerbil/compiler/optimize-ann__0.o1
shrinking /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03/lib/gerbil/compiler/optimize-ann__rt.o1
shrinking /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03/lib/gerbil/compiler/driver__rt.o1
shrinking /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03/lib/gerbil/core$_expander-runtime___rt.o1
shrinking /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03/lib/gerbil/core$_sugar_$_sugar_1___rt.o1
patching script interpreter paths in /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03
checking for references to /tmp/nix-build-gerbil-unstable-2018-04-03.drv-0 in /nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03...
/nix/store/bgw6s7sb75av0af2fh7xxzsq3zricn2n-gambit-4.8.9
/nix/store/2ax53lahij9pmiwscq1ndc5b4i6mxkwb-gambit-unstable-2018-03-26
/nix/store/38pa6ljzhx3n66br3vss039v9ydqfhl5-gerbil-unstable-2018-04-03
```
