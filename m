From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.2 -> 1.8.8
Date: Fri, 17 Aug 2018 09:25:02 +0000
Message-ID: <45219.c413809913@nixpkgs.nixlore.dev>
In-Reply-To: <45219@nixpkgs.nixlore.dev>
References: <45219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45219#issuecomment-413809913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45219&attempt_id=9c49407c-31ae-417f-a6ae-3a43a753dc51)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev
shrinking /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/bin/hb-ot-shape-closure
shrinking /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/bin/hb-subset
shrinking /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/bin/hb-shape
shrinking /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/bin/hb-view
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/lib  /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev/bin
patching script interpreter paths in /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev
checking for references to /build in /nix/store/sywn80qcwlkp10f48b89df09w07gmjih-harfbuzz-icu-1.8.8-dev...
/nix/store/2ccyjvc5s3whkqnwq7prrd4xr5sfask8-harfbuzz-icu-1.8.8
```
