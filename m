From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Wed, 07 Nov 2018 08:34:47 +0000
Message-ID: <49780.c436545416@nixpkgs.nixlore.dev>
In-Reply-To: <49780@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#issuecomment-436545416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49780&attempt_id=7fb67a25-5a5f-4c6b-98f0-c00ff8848797)

Attempted: coqPackages.ssreflect, coqPackages_8_5.ssreflect

Partial log (click to expand)
```
INSTALL ssrnotations.glob /nix/store/p8zp6w6hpv23rnbcv9kpxqgv5rwln67i-coq8.8-ssreflect-1.7.0/lib/coq/8.8/user-contrib/mathcomp/ssreflect/
INSTALL ssrmatching.glob /nix/store/p8zp6w6hpv23rnbcv9kpxqgv5rwln67i-coq8.8-ssreflect-1.7.0/lib/coq/8.8/user-contrib/mathcomp/ssreflect/
make[1]: Entering directory '/private/tmp/nix-build-coq8.8-ssreflect-1.7.0.drv-0/source/mathcomp/ssreflect'
make[1]: Leaving directory '/private/tmp/nix-build-coq8.8-ssreflect-1.7.0.drv-0/source/mathcomp/ssreflect'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8zp6w6hpv23rnbcv9kpxqgv5rwln67i-coq8.8-ssreflect-1.7.0/lib
patching script interpreter paths in /nix/store/p8zp6w6hpv23rnbcv9kpxqgv5rwln67i-coq8.8-ssreflect-1.7.0
/nix/store/p8zp6w6hpv23rnbcv9kpxqgv5rwln67i-coq8.8-ssreflect-1.7.0
/nix/store/p7rmhj02zqfz1jrjgs8msvcy5yhqyic9-coq8.5-ssreflect-1.6.1
```
