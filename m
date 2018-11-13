From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Tue, 13 Nov 2018 14:37:21 +0000
Message-ID: <50313.c438288098@nixpkgs.nixlore.dev>
In-Reply-To: <50313@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#issuecomment-438288098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50313&attempt_id=c6b45039-1762-4111-8aac-8f7416104cec)

Attempted: autospotting

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
shrinking /nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin/bin/AutoSpotting
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin/bin
patching script interpreter paths in /nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
checking for references to /build in /nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/1x0r976h1238gnmn309val5ylcg2d1xv-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
```
