From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.4 -> 2.2.5
Date: Fri, 23 Feb 2018 10:09:32 +0000
Message-ID: <35386.c367966481@nixpkgs.nixlore.dev>
In-Reply-To: <35386@nixpkgs.nixlore.dev>
References: <35386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35386#issuecomment-367966481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35386&attempt_id=0301b6d7-eb0b-4691-bc60-2eb7db2f83f1)

Partial log (click to expand)
```
shrinking /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/bin/gpgconf
gzipping man pages under /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/lib  /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/libexec  /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/bin  /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/sbin 
patching script interpreter paths in /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5
/nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gnupg-2.2.5.drv-0 in /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5...
moving /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/sbin/* to /nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5/bin
/nix/store/fb9df3s0jk4blhj2582kvmp7139iarfj-gnupg-2.2.5
```
