From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: 3.26.3 -> 3.28.0
Date: Thu, 15 Mar 2018 14:44:06 +0000
Message-ID: <37113.c373400377@nixpkgs.nixlore.dev>
In-Reply-To: <37113@nixpkgs.nixlore.dev>
References: <37113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37113#issuecomment-373400377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37113&attempt_id=12c83c89-cd72-420e-a8b6-0b0d56301697)

Attempted: simple-scan

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0/bin/simple-scan
shrinking RPATHs of ELF executables and libraries in /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0
shrinking /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0/bin/.simple-scan-wrapped
gzipping man pages under /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0/bin 
patching script interpreter paths in /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0
checking for references to /tmp/nix-build-simple-scan-3.28.0.drv-0 in /nix/store/bb9qma14kl1zzqy4rsgsrw3dk40b9dg0-simple-scan-3.28.0...
```
