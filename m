From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gtksourceview: fix build on Darwin
Date: Fri, 06 Apr 2018 15:33:05 +0000
Message-ID: <38512.c379290483@nixpkgs.nixlore.dev>
In-Reply-To: <38512@nixpkgs.nixlore.dev>
References: <38512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38512#issuecomment-379290483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38512&attempt_id=61fa8611-7176-4537-b22c-01465e5d6b7d)

Attempted: gnome3.gtksourceview

Partial log (click to expand)
```
shrinking /nix/store/6qk19w2qkynkn4mgji0rq2fslm6ca2hc-gtksourceview-3.24.6/lib/libgtksourceview-3.0.so.1.8.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qk19w2qkynkn4mgji0rq2fslm6ca2hc-gtksourceview-3.24.6/lib
patching script interpreter paths in /nix/store/6qk19w2qkynkn4mgji0rq2fslm6ca2hc-gtksourceview-3.24.6
checking for references to /build in /nix/store/6qk19w2qkynkn4mgji0rq2fslm6ca2hc-gtksourceview-3.24.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/fmzqd570878jcg8y47vly3vl5f0dbij5-gtksourceview-3.24.6-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmzqd570878jcg8y47vly3vl5f0dbij5-gtksourceview-3.24.6-dev/lib
patching script interpreter paths in /nix/store/fmzqd570878jcg8y47vly3vl5f0dbij5-gtksourceview-3.24.6-dev
checking for references to /build in /nix/store/fmzqd570878jcg8y47vly3vl5f0dbij5-gtksourceview-3.24.6-dev...
```
