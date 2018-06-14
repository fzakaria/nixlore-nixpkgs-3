From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_min: 0.61.0 -> 0.65.0
Date: Thu, 14 Jun 2018 06:54:36 +0000
Message-ID: <41973.c397191195@nixpkgs.nixlore.dev>
In-Reply-To: <41973@nixpkgs.nixlore.dev>
References: <41973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41973#issuecomment-397191195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41973&attempt_id=e20ff68e-0e67-429d-80e2-0a5115f28b6e)

Attempted: poppler_min

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8gqqjg7rhnh1asvixa758ilzvg23ysa-poppler-min-0.65.0/lib
patching script interpreter paths in /nix/store/d8gqqjg7rhnh1asvixa758ilzvg23ysa-poppler-min-0.65.0
checking for references to /build in /nix/store/d8gqqjg7rhnh1asvixa758ilzvg23ysa-poppler-min-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/9i4h5f2p5r6q4vz708kclmwj13iwh8nv-poppler-min-0.65.0-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i4h5f2p5r6q4vz708kclmwj13iwh8nv-poppler-min-0.65.0-dev/lib
patching script interpreter paths in /nix/store/9i4h5f2p5r6q4vz708kclmwj13iwh8nv-poppler-min-0.65.0-dev
checking for references to /build in /nix/store/9i4h5f2p5r6q4vz708kclmwj13iwh8nv-poppler-min-0.65.0-dev...
/nix/store/d8gqqjg7rhnh1asvixa758ilzvg23ysa-poppler-min-0.65.0
```
