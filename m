From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Thu, 25 Oct 2018 15:32:23 +0000
Message-ID: <48734.c433098188@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-433098188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=0d3a8e7b-9366-4696-bd66-cb89e1af67c8)

Attempted: cairo

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a02bb9akrwkm4aw5b3sj5glmr0007iim-cairo-1.16.0-dev/lib  /nix/store/a02bb9akrwkm4aw5b3sj5glmr0007iim-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/a02bb9akrwkm4aw5b3sj5glmr0007iim-cairo-1.16.0-dev
/nix/store/a02bb9akrwkm4aw5b3sj5glmr0007iim-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a02bb9akrwkm4aw5b3sj5glmr0007iim-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9jrkm0ns0yrbsh15asrxr2912y751zmd-cairo-1.16.0-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9jrkm0ns0yrbsh15asrxr2912y751zmd-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/9jrkm0ns0yrbsh15asrxr2912y751zmd-cairo-1.16.0-devdoc...
/nix/store/xmglg9y6yign906hpl45ybpr0faxrdn1-cairo-1.16.0
```
