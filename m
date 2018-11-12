From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.bignums: enable for Coq version 8.9
Date: Mon, 12 Nov 2018 11:31:22 +0000
Message-ID: <50264.c437847351@nixpkgs.nixlore.dev>
In-Reply-To: <50264@nixpkgs.nixlore.dev>
References: <50264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50264#issuecomment-437847351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50264&attempt_id=f9a7368a-b47d-4a27-8824-7b152fba48ea)

Attempted: coqPackages_8_9.bignums

Partial log (click to expand)
```
INSTALL bignums_syntax_plugin.cmxa /nix/store/96ri7fnhg8c863liy53iyfyv7vz2096f-coq8.9-bignums/lib/coq/8.9/user-contrib/Bignums/
INSTALL bignums_syntax_plugin.cmx /nix/store/96ri7fnhg8c863liy53iyfyv7vz2096f-coq8.9-bignums/lib/coq/8.9/user-contrib/Bignums/
make[2]: Entering directory '/private/tmp/nix-build-coq8.9-bignums.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-coq8.9-bignums.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-coq8.9-bignums.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/96ri7fnhg8c863liy53iyfyv7vz2096f-coq8.9-bignums/lib
patching script interpreter paths in /nix/store/96ri7fnhg8c863liy53iyfyv7vz2096f-coq8.9-bignums
/nix/store/96ri7fnhg8c863liy53iyfyv7vz2096f-coq8.9-bignums
```
