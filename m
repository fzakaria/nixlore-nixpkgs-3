From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 11:49:23 +0000
Message-ID: <43340.c404141379@nixpkgs.nixlore.dev>
In-Reply-To: <43340@nixpkgs.nixlore.dev>
References: <43340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43340#issuecomment-404141379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43340&attempt_id=fdc0d1ab-e82e-4ce1-9cf5-71173c5e0984)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
Patching '/nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev
Patching '/nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev
Patching '/nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xypk8pv0r3mywncic8qpdai6zrw48hq4-harfbuzz-icu-1.8.2/lib
patching script interpreter paths in /nix/store/xypk8pv0r3mywncic8qpdai6zrw48hq4-harfbuzz-icu-1.8.2
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev/lib  /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev/bin
patching script interpreter paths in /nix/store/w2jv0xnjj0ahybawpapkcbhfnx4vhggy-harfbuzz-icu-1.8.2-dev
/nix/store/xypk8pv0r3mywncic8qpdai6zrw48hq4-harfbuzz-icu-1.8.2
```
