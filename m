From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.8.0 -> 1.8.1
Date: Wed, 04 Jul 2018 07:46:48 +0000
Message-ID: <43005.c402393735@nixpkgs.nixlore.dev>
In-Reply-To: <43005@nixpkgs.nixlore.dev>
References: <43005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43005#issuecomment-402393735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43005&attempt_id=c57238db-ba87-4762-9720-59a516d53ffe)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/1dcdlx6mjhmlfcwhwrh020b6ldpwamd5-harfbuzz-icu-1.8.1/lib': Directory not empty
Patching '/nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev
Patching '/nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev
Patching '/nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dcdlx6mjhmlfcwhwrh020b6ldpwamd5-harfbuzz-icu-1.8.1/lib
patching script interpreter paths in /nix/store/1dcdlx6mjhmlfcwhwrh020b6ldpwamd5-harfbuzz-icu-1.8.1
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev/lib  /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev/bin
patching script interpreter paths in /nix/store/np8z3qanaw8ib621lk2b28zygr2zwlxm-harfbuzz-icu-1.8.1-dev
```
