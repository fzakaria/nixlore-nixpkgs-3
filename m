From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.1(.0), radare2 qt gui
Date: Sat, 17 Feb 2018 10:52:35 +0000
Message-ID: <33198.c366433226@nixpkgs.nixlore.dev>
In-Reply-To: <33198@nixpkgs.nixlore.dev>
References: <33198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33198#issuecomment-366433226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33198&attempt_id=54a9b7a9-b57f-4bfd-8861-4f5175b8c958)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1
shrinking /nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1/bin/cutter
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1/bin
patching script interpreter paths in /nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1
checking for references to /build in /nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/ii13qd8qp0fgpb8yn6lqwz4z10dy6mk2-radare2-cutter-1.1
```
