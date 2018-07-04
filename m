From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.0 -> 1.8.1
Date: Wed, 04 Jul 2018 07:53:28 +0000
Message-ID: <43005.c402395463@nixpkgs.nixlore.dev>
In-Reply-To: <43005@nixpkgs.nixlore.dev>
References: <43005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43005#issuecomment-402395463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43005&attempt_id=35ad7d9f-818d-43bb-a6d2-95d8281a86c7)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev
shrinking /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/bin/hb-ot-shape-closure
shrinking /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/bin/hb-subset
shrinking /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/bin/hb-shape
shrinking /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/bin/hb-view
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/lib  /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev/bin
patching script interpreter paths in /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev
checking for references to /build in /nix/store/p9vzp4p3iid7r6528awap03j8y5s235n-harfbuzz-icu-1.8.1-dev...
/nix/store/2qlxmx8wv6wjdfsczchmqkdjbb6lqq02-harfbuzz-icu-1.8.1
```
