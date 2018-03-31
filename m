From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.5 -> 1.7.6
Date: Sat, 31 Mar 2018 14:20:07 +0000
Message-ID: <38224.c377696266@nixpkgs.nixlore.dev>
In-Reply-To: <38224@nixpkgs.nixlore.dev>
References: <38224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38224#issuecomment-377696266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38224&attempt_id=3e5f3250-bdc2-4ff6-a156-dbabac7b24c3)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
Patching '/nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev
Patching '/nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev
Patching '/nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8af8a2kgj46a33s1hpx3ypc2nwgz1rvk-harfbuzz-icu-1.7.6/lib
patching script interpreter paths in /nix/store/8af8a2kgj46a33s1hpx3ypc2nwgz1rvk-harfbuzz-icu-1.7.6
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev/lib  /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev/bin
patching script interpreter paths in /nix/store/wsirm9f2kacxdy5cblqpc4zhyibqbdg9-harfbuzz-icu-1.7.6-dev
/nix/store/8af8a2kgj46a33s1hpx3ypc2nwgz1rvk-harfbuzz-icu-1.7.6
```
