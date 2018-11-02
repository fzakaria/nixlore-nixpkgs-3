From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.6.2 -> 3.6.3
Date: Fri, 02 Nov 2018 12:56:03 +0000
Message-ID: <49641.c435370199@nixpkgs.nixlore.dev>
In-Reply-To: <49641@nixpkgs.nixlore.dev>
References: <49641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49641#issuecomment-435370199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49641&attempt_id=8f63c35d-62b1-4721-95fe-0013223376cd)

Attempted: openmw

Partial log (click to expand)
```
shrinking /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin/openmw-iniimporter
shrinking /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin/esmtool
shrinking /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin/bsatool
shrinking /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin/openmw-launcher
shrinking /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin/openmw
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0/bin
patching script interpreter paths in /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0
checking for references to /build in /nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0...
/nix/store/3gca7indg37w4dkd5y5hr0s1fgkg5fm9-openmw-0.43.0
```
