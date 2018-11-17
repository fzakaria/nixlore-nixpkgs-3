From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: 1.6.1pre2622_f10999a -> 1.6.1pre2706_d5ad09c
Date: Sat, 17 Nov 2018 21:37:36 +0000
Message-ID: <50525.c439649433@nixpkgs.nixlore.dev>
In-Reply-To: <50525@nixpkgs.nixlore.dev>
References: <50525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50525#issuecomment-439649433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50525&attempt_id=0310a5c6-397d-48a2-bd97-27f071875d65)

Attempted: nixopsUnstable

Partial log (click to expand)
```
'nix/vpc-subnet.nix' -> '/nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/share/nix/nixops/vpc-subnet.nix'
'nix/vpc.nix' -> '/nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/share/nix/nixops/vpc.nix'
post-installation fixup
gzipping man pages under /nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/lib  /nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/bin
patching script interpreter paths in /nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c
/nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/share/nix/nixops/generate-ec2-properties.py: interpreter directive changed from " /usr/bin/env python2" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2"
wrapping `/nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c/bin/.nixops-wrapped'...
/nix/store/4hcfx8agcqy1kha36q48w4vg1vjgrh97-nixops-1.6.1pre2706_d5ad09c
```
