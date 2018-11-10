From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.1.0 -> 5.0.0
Date: Sat, 10 Nov 2018 03:50:13 +0000
Message-ID: <50114.c437555819@nixpkgs.nixlore.dev>
In-Reply-To: <50114@nixpkgs.nixlore.dev>
References: <50114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50114#issuecomment-437555819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50114&attempt_id=301f38ed-4baa-49b1-af4b-3576a8ae5099)

Attempted: flacon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0
shrinking /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0/bin
patching script interpreter paths in /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0
checking for references to /build in /nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/zzg9qlvac35b46fnc1dlcf6mxv53223i-flacon-5.0.0
```
