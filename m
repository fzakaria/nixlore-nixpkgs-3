From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.8.2 -> 1.8.3
Date: Sun, 30 Sep 2018 06:18:23 +0000
Message-ID: <47547.c425697772@nixpkgs.nixlore.dev>
In-Reply-To: <47547@nixpkgs.nixlore.dev>
References: <47547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47547#issuecomment-425697772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47547&attempt_id=a43cdbbc-a6fd-44cd-86d8-b4ae324366a5)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zkv7knyzwv4y8aggm4qr8r3x8wvgfvxw-lz4-1.8.3/lib  /nix/store/zkv7knyzwv4y8aggm4qr8r3x8wvgfvxw-lz4-1.8.3/bin
patching script interpreter paths in /nix/store/zkv7knyzwv4y8aggm4qr8r3x8wvgfvxw-lz4-1.8.3
checking for references to /build in /nix/store/zkv7knyzwv4y8aggm4qr8r3x8wvgfvxw-lz4-1.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/szcqi6g285h13iwynp1crhiq9xjf4zrq-lz4-1.8.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/szcqi6g285h13iwynp1crhiq9xjf4zrq-lz4-1.8.3-dev/lib
patching script interpreter paths in /nix/store/szcqi6g285h13iwynp1crhiq9xjf4zrq-lz4-1.8.3-dev
checking for references to /build in /nix/store/szcqi6g285h13iwynp1crhiq9xjf4zrq-lz4-1.8.3-dev...
/nix/store/zkv7knyzwv4y8aggm4qr8r3x8wvgfvxw-lz4-1.8.3
```
