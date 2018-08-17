From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.2 -> 1.8.8
Date: Fri, 17 Aug 2018 09:18:03 +0000
Message-ID: <45219.c413808116@nixpkgs.nixlore.dev>
In-Reply-To: <45219@nixpkgs.nixlore.dev>
References: <45219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45219#issuecomment-413808116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45219&attempt_id=2c934b80-9d90-4c9e-92ac-5dacf91b2c86)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/2k0mpk5vvgfd4m5v4nyyx9xangd3k1kk-harfbuzz-icu-1.8.8/lib': Directory not empty
Patching '/nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev
Patching '/nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev
Patching '/nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2k0mpk5vvgfd4m5v4nyyx9xangd3k1kk-harfbuzz-icu-1.8.8/lib
patching script interpreter paths in /nix/store/2k0mpk5vvgfd4m5v4nyyx9xangd3k1kk-harfbuzz-icu-1.8.8
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev/lib  /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev/bin
patching script interpreter paths in /nix/store/19qkk09699px9x7i85khbipyjr87x1mx-harfbuzz-icu-1.8.8-dev
```
