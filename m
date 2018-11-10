From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.2.99 -> 3.3.0
Date: Sat, 10 Nov 2018 03:07:35 +0000
Message-ID: <50108.c437553658@nixpkgs.nixlore.dev>
In-Reply-To: <50108@nixpkgs.nixlore.dev>
References: <50108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50108#issuecomment-437553658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50108&attempt_id=06b25ef6-28e1-4deb-befd-6645b8d92136)

Attempted: gImageReader

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0/bin/gimagereader-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0
shrinking /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0/bin/.gimagereader-gtk-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0/bin
patching script interpreter paths in /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0
checking for references to /build in /nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0...
/nix/store/kwn1pbs3bb8fw5636a8nmz8yyzwa6jyc-gImageReader-3.3.0
```
