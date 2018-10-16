From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: 0.6.4 -> 0.6.5
Date: Tue, 16 Oct 2018 07:04:40 +0000
Message-ID: <48528.c430124623@nixpkgs.nixlore.dev>
In-Reply-To: <48528@nixpkgs.nixlore.dev>
References: <48528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48528#issuecomment-430124623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48528&attempt_id=be0c2ab1-a919-4b3d-bc4d-560d2040a3d1)

Attempted: teeworlds

Partial log (click to expand)
```
'CMakeCache.txt' -> '/nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5/share/doc/teeworlds/CMakeCache.txt'
'install_manifest.txt' -> '/nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5/share/doc/teeworlds/install_manifest.txt'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5
shrinking /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5/bin/teeworlds_srv
shrinking /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5/bin/teeworlds
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5/bin
patching script interpreter paths in /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5
checking for references to /build in /nix/store/zlxz2xcp43zx6bj1dl3991br3z4cyysv-teeworlds-0.6.5...
```
