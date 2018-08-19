From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Sun, 19 Aug 2018 14:20:37 +0000
Message-ID: <45013.c414130945@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-414130945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45013&attempt_id=826c7af2-7ebf-4bcd-a49b-4e12ec8d86f7)

Attempted: fflas-ffpack

Partial log (click to expand)
```
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/install -c fflas-ffpack-config '/nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/bin'
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/mkdir -p '/nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/lib/pkgconfig'
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/install -c -m 644 fflas-ffpack.pc '/nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-fflas-ffpack-2.3.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fflas-ffpack-2.3.2.drv-0/source'
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/lib  /nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2
/nix/store/7ja9ld59gji077yqfjzzksh4y75icmzl-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/bash"
```
