From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: 1.6.15 -> 1.6.16
Date: Wed, 28 Feb 2018 02:18:09 +0000
Message-ID: <35920.c369097874@nixpkgs.nixlore.dev>
In-Reply-To: <35920@nixpkgs.nixlore.dev>
References: <35920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35920#issuecomment-369097874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35920&attempt_id=a7f7682b-6684-4d81-8c32-06d75ce5a7d1)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ft2nfdump.1 nfcapd.1 nfdump.1 nfexpire.1 nfprofile.1 nfreplay.1 nfanon.1 sfcapd.1 '/nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-nfdump-1.6.16.drv-0/source/man'
make[1]: Leaving directory '/private/tmp/nix-build-nfdump-1.6.16.drv-0/source/man'
post-installation fixup
gzipping man pages under /nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16/lib  /nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16/bin
patching script interpreter paths in /nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16
/nix/store/vvqkvhysfmydjaj1ni1z2cg41l2dlrn7-nfdump-1.6.16
```
