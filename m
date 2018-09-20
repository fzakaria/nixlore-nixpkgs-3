From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzzFull: 1.8.8 -> 1.9.0
Date: Thu, 20 Sep 2018 20:07:00 +0000
Message-ID: <47046.c423315568@nixpkgs.nixlore.dev>
In-Reply-To: <47046@nixpkgs.nixlore.dev>
References: <47046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47046#issuecomment-423315568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47046&attempt_id=669b5f32-1b5a-43cb-9824-6d934f1e4fbf)

Attempted: harfbuzzFull

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev
shrinking /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/bin/hb-subset
shrinking /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/bin/hb-shape
shrinking /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/bin/hb-view
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/lib  /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev/bin
patching script interpreter paths in /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev
checking for references to /build in /nix/store/y8wblykbmajmnsybd9sm311f94bajvff-harfbuzz-icu-1.9.0-dev...
/nix/store/944zh7hax3lish13xxcfvaxz3hpgx3bx-harfbuzz-icu-1.9.0
```
