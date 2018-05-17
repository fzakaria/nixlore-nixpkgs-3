From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xqilla: 2.3.3 -> 2.3.4
Date: Thu, 17 May 2018 05:54:59 +0000
Message-ID: <40628.c389753250@nixpkgs.nixlore.dev>
In-Reply-To: <40628@nixpkgs.nixlore.dev>
References: <40628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40628#issuecomment-389753250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40628&attempt_id=6167a60f-deab-4a5d-817c-fe754ccb2c57)

Attempted: xqilla

Partial log (click to expand)
```
make[1]: Leaving directory '/build/XQilla-2.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4
shrinking /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4/bin/xqilla
shrinking /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4/lib/libxqilla.so.2.4.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4/lib  /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4/bin
patching script interpreter paths in /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4
checking for references to /build in /nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4...
/nix/store/q0djr7z4ixv0mx02crj7ifqapgm54crr-xqilla-2.3.4
```
