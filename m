From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.21 -> 1.10.23
Date: Sat, 13 Oct 2018 23:16:04 +0000
Message-ID: <48340.c429582996@nixpkgs.nixlore.dev>
In-Reply-To: <48340@nixpkgs.nixlore.dev>
References: <48340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48340#issuecomment-429582996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48340&attempt_id=7a2594b0-7f3c-48e8-8a34-468bdd2117e4)

Attempted: workrave

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23/bin/workrave
shrinking RPATHs of ELF executables and libraries in /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23
shrinking /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23/lib/libworkrave-private-1.0.so.0.0.0
shrinking /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23/bin/.workrave-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23/lib  /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23/bin
patching script interpreter paths in /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23
checking for references to /build in /nix/store/pdl32l5laj761dy9ji7mh45k5ilmqaq5-workrave-1.10.23...
```
