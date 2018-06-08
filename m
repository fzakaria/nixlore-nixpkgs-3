From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180519 -> 20180606
Date: Fri, 08 Jun 2018 17:39:42 +0000
Message-ID: <41717.c395834453@nixpkgs.nixlore.dev>
In-Reply-To: <41717@nixpkgs.nixlore.dev>
References: <41717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41717#issuecomment-395834453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41717&attempt_id=f076af7c-d77e-447b-b52b-38d1046d17ad)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606/bin
patching script interpreter paths in /nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606
/nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
checking for references to /build in /nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606...
/nix/store/n9vy7s7wqv75jx00iazqd04ff4n0nkw9-chirp-daily-20180606
```
