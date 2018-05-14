From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 6.6.0 -> 6.8.0
Date: Mon, 14 May 2018 08:21:15 +0000
Message-ID: <40481.c388735407@nixpkgs.nixlore.dev>
In-Reply-To: <40481@nixpkgs.nixlore.dev>
References: <40481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40481#issuecomment-388735407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40481&attempt_id=e4084333-1138-41c3-a4e8-66e301a93682)

Attempted: libsForQt5.mlt

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xp3sq5n9xcqwibdcwlnw1kndc67ykpb9-mlt-6.8.0/lib  /nix/store/xp3sq5n9xcqwibdcwlnw1kndc67ykpb9-mlt-6.8.0/bin
patching script interpreter paths in /nix/store/xp3sq5n9xcqwibdcwlnw1kndc67ykpb9-mlt-6.8.0
checking for references to /build in /nix/store/xp3sq5n9xcqwibdcwlnw1kndc67ykpb9-mlt-6.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/x55n2vy81zkji7x9dbc58aw367kwiyv8-mlt-6.8.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x55n2vy81zkji7x9dbc58aw367kwiyv8-mlt-6.8.0-dev/lib
patching script interpreter paths in /nix/store/x55n2vy81zkji7x9dbc58aw367kwiyv8-mlt-6.8.0-dev
checking for references to /build in /nix/store/x55n2vy81zkji7x9dbc58aw367kwiyv8-mlt-6.8.0-dev...
postPatchMkspecs
```
