From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2-P2 -> 9.12.3
Date: Sat, 10 Nov 2018 16:50:53 +0000
Message-ID: <50189.c437597783@nixpkgs.nixlore.dev>
In-Reply-To: <50189@nixpkgs.nixlore.dev>
References: <50189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50189#issuecomment-437597783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50189&attempt_id=0380d987-070f-4bef-9e06-b7bf0964cf60)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/j8wxcnrz9kh6bcci3brdj8rcsm9km3jg-bind-9.12.3-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/j8wxcnrz9kh6bcci3brdj8rcsm9km3jg-bind-9.12.3-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d3a5479ida2g1hs09sfnzq7n2hgb5ihs-bind-9.12.3-dnsutils/bin
patching script interpreter paths in /nix/store/d3a5479ida2g1hs09sfnzq7n2hgb5ihs-bind-9.12.3-dnsutils
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx2wpkwqx1v5g0nkzakr1cdnlqq4lajp-bind-9.12.3-host/bin
patching script interpreter paths in /nix/store/wx2wpkwqx1v5g0nkzakr1cdnlqq4lajp-bind-9.12.3-host
/nix/store/wkv29x3gpx1qcypdfgg63gprrbb7wg2p-bind-9.12.3
```
