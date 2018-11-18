From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 0.9.2 -> 0.9.3
Date: Sun, 18 Nov 2018 11:24:20 +0000
Message-ID: <50575.c439685386@nixpkgs.nixlore.dev>
In-Reply-To: <50575@nixpkgs.nixlore.dev>
References: <50575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50575#issuecomment-439685386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50575&attempt_id=09cf2dfd-6295-418a-a0fc-10df42c91dee)

Attempted: samplv1

Partial log (click to expand)
```
shrinking /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/lib/lv2/samplv1.lv2/samplv1.so
shrinking /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/lib/libsamplv1_ui.so.0.9.3
shrinking /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/lib/libsamplv1.so.0.9.3
gzipping man pages under /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/lib  /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3/bin
patching script interpreter paths in /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3
checking for references to /build in /nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3...
postPatchMkspecs
/nix/store/y6vpgx23ryqdwar174gqqip4xkbr6z68-samplv1-0.9.3
```
