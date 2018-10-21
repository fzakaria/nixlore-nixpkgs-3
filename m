From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.7.9 -> 4.7.10
Date: Sun, 21 Oct 2018 21:11:30 +0000
Message-ID: <48787.c431704305@nixpkgs.nixlore.dev>
In-Reply-To: <48787@nixpkgs.nixlore.dev>
References: <48787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48787#issuecomment-431704305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48787&attempt_id=c24f65e2-103f-4bdf-9fb1-ce42e2d54ed9)

Attempted: samba, sambaFull

Partial log (click to expand)
```
/nix/store/44k81ihnb890h5p5mvgk1xl56652hiip-samba-4.7.10/sbin/samba_upgradedns: interpreter directive changed from "/usr/bin/env python" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python"
moving /nix/store/44k81ihnb890h5p5mvgk1xl56652hiip-samba-4.7.10/sbin/* to /nix/store/44k81ihnb890h5p5mvgk1xl56652hiip-samba-4.7.10/bin
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyaahpm7mxpryivk84z29v89jb1jlq7d-samba-4.7.10-dev/lib
patching script interpreter paths in /nix/store/xyaahpm7mxpryivk84z29v89jb1jlq7d-samba-4.7.10-dev
gzipping man pages under /nix/store/7qprzm27ljx0m0aa1q0hmv4q0d6mlmf1-samba-4.7.10-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7qprzm27ljx0m0aa1q0hmv4q0d6mlmf1-samba-4.7.10-man
/nix/store/7siv18nri1fvgpnwidlhjyi86nwz33yd-samba-4.7.10
/nix/store/44k81ihnb890h5p5mvgk1xl56652hiip-samba-4.7.10
```
