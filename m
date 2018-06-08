From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 15:27:41 +0000
Message-ID: <41690.c395796878@nixpkgs.nixlore.dev>
In-Reply-To: <41690@nixpkgs.nixlore.dev>
References: <41690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41690#issuecomment-395796878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41690&attempt_id=4015b43b-7968-4e95-9499-76ecaf2826b3)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev
shrinking /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/bin/hb-subset
shrinking /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/bin/hb-shape
shrinking /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/bin/hb-view
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/lib  /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev/bin
patching script interpreter paths in /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev
checking for references to /build in /nix/store/vd7068hkppyaca6f3lv7di5bz6cag234-harfbuzz-icu-1.8.0-dev...
/nix/store/ag28n3pql4fpj71z8ygy5fh56vc4ml5b-harfbuzz-icu-1.8.0
```
