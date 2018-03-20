From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:17:46 +0000
Message-ID: <37459.c374659759@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374659759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=f37ed53f-ceeb-4c00-84be-ec3e0d7221de)

Attempted: nix-serve

Partial log (click to expand)
```
  INST   /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0/lib/perl5/site_perl/5.24.3/darwin-2level/Nix/Config.pm
  INST   /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0/lib/perl5/site_perl/5.24.3/darwin-2level/Nix/Utils.pm
  MKDIR  /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0/lib/perl5/site_perl/5.24.3/darwin-2level/auto/Nix/Store/
  LD     /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0/lib/perl5/site_perl/5.24.3/darwin-2level/auto/Nix/Store/Store.dylib
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0/lib
patching script interpreter paths in /nix/store/52d49fb0iy1bk8n8rz546797wc3kgks8-nix-perl-2.0
cannot build derivation '/nix/store/h0zs7ga7rjdd01ay3ighkp33s70dsadg-nix-serve-0.2-7e09caa.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h0zs7ga7rjdd01ay3ighkp33s70dsadg-nix-serve-0.2-7e09caa.drv' failed
```
