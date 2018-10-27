From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.9 -> 2.0
Date: Sat, 27 Oct 2018 06:05:10 +0000
Message-ID: <49216.c433594349@nixpkgs.nixlore.dev>
In-Reply-To: <49216@nixpkgs.nixlore.dev>
References: <49216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49216#issuecomment-433594349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49216&attempt_id=84cd7e75-f541-4540-b1b0-8f3c2557bf86)

Attempted: nnn

Partial log (click to expand)
```
install -m 0755 -d /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/share/man/man1
install -m 0644 nnn.1 /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/share/man/man1
install -m 0644 nlay.1 /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/bin
patching script interpreter paths in /nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0
/nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ma4z212jchs89mar0xxw9gdfzrng0b6j-nnn-2.0
```
