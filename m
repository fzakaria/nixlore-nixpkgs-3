From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 04:17:12 +0000
Message-ID: <41162.c392414610@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392414610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=aceeea69-8c67-47d2-908e-ef101bc40d9f)

Attempted: wxhexeditor, exrtools, gnuclad, nix-tour, xrandr-invert-colors

The following builds were skipped because they don't evaluate on aarch64-linux: yi, cura-lulzbot

Partial log (click to expand)
```
shrinking /nix/store/r1bgifwrsb5np2bnd5a7wmyrd8y4dqd9-wxHexEditor-0.24/bin/wxHexEditor
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1bgifwrsb5np2bnd5a7wmyrd8y4dqd9-wxHexEditor-0.24/bin
patching script interpreter paths in /nix/store/r1bgifwrsb5np2bnd5a7wmyrd8y4dqd9-wxHexEditor-0.24
checking for references to /build in /nix/store/r1bgifwrsb5np2bnd5a7wmyrd8y4dqd9-wxHexEditor-0.24...
/nix/store/r1bgifwrsb5np2bnd5a7wmyrd8y4dqd9-wxHexEditor-0.24
/nix/store/sj6q72frpw0w82y616z74sdhbhg52yib-exrtools-0.4
/nix/store/xd3zk56jvdkwmas98r7nhs73apqpkn24-gnuclad-0.2.4
/nix/store/hx8p4xmp8yj6ffv7a4yv472fff5lgpab-nix-tour-0.0.1
/nix/store/9lvl4kv83n5d5x54nbnykiifxv708b5g-xrandr-invert-colors-0.01
```
