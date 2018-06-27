From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: 2.0.5 -> 2.0.6
Date: Wed, 27 Jun 2018 20:27:49 +0000
Message-ID: <42671.c400817793@nixpkgs.nixlore.dev>
In-Reply-To: <42671@nixpkgs.nixlore.dev>
References: <42671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42671#issuecomment-400817793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42671&attempt_id=b47baf2c-398e-4400-968a-61b130cf67bf)

Attempted: safeeyes

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6/bin/safeeyes
shrinking RPATHs of ELF executables and libraries in /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6/lib  /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6/bin
patching script interpreter paths in /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6
checking for references to /build in /nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6...
wrapping `/nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6/bin/.safeeyes-wrapped'...
/nix/store/z1bdip6sp2ma6z7lnxk902f90ind0z0w-safeeyes-2.0.6
```
