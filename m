From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: update hash missed in update to 0.43.0
Date: Mon, 30 Apr 2018 19:11:02 +0000
Message-ID: <39738.c385498854@nixpkgs.nixlore.dev>
In-Reply-To: <39738@nixpkgs.nixlore.dev>
References: <39738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39738#issuecomment-385498854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39738&attempt_id=612a3529-f8f4-4164-9d1b-424cadb37031)

Attempted: openmw

Partial log (click to expand)
```
shrinking /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin/esmtool
shrinking /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin/openmw-iniimporter
shrinking /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin/openmw-essimporter
shrinking /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin/openmw-cs
shrinking /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin/openmw-wizard
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0/bin
patching script interpreter paths in /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0
checking for references to /build in /nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0...
/nix/store/0bl5h65vdlpmd9xhpjdj2sy27xb6z12x-openmw-0.43.0
```
