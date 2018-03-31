From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.5 -> 1.7.6
Date: Sat, 31 Mar 2018 14:25:06 +0000
Message-ID: <38224.c377696619@nixpkgs.nixlore.dev>
In-Reply-To: <38224@nixpkgs.nixlore.dev>
References: <38224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38224#issuecomment-377696619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38224&attempt_id=c4b80eb8-fc7f-4a90-9ea5-a1bebb1a7582)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev
shrinking /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/bin/hb-ot-shape-closure
shrinking /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/bin/hb-subset
shrinking /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/bin/hb-shape
shrinking /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/bin/hb-view
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/lib  /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev/bin
patching script interpreter paths in /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev
checking for references to /build in /nix/store/j9w8jlba3vad2blnjddiai7fi0cff6k5-harfbuzz-icu-1.7.6-dev...
/nix/store/l7i7zippvil6h1z3pznfsl1plmky7qd6-harfbuzz-icu-1.7.6
```
