From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180906 -> 20181009
Date: Tue, 16 Oct 2018 07:10:26 +0000
Message-ID: <48530.c430126107@nixpkgs.nixlore.dev>
In-Reply-To: <48530@nixpkgs.nixlore.dev>
References: <48530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48530#issuecomment-430126107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48530&attempt_id=19631933-0a8c-42aa-a6a4-2c5dbde24288)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009/bin
patching script interpreter paths in /nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009
/nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
/nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009...
/nix/store/vbab4pilag9pjfhdr7z4fxf0yi25i23h-chirp-daily-20181009
```
