From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.42 -> 1.14.44
Date: Tue, 04 Sep 2018 19:14:39 +0000
Message-ID: <46054.c418485196@nixpkgs.nixlore.dev>
In-Reply-To: <46054@nixpkgs.nixlore.dev>
References: <46054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46054#issuecomment-418485196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46054&attempt_id=0b3ef820-0107-44e9-80eb-62c7307eca83)

Attempted: libgsf

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44/share': Directory not empty
Patching '/nix/store/znzyq5jjlmfpka9pqiy7jy8jfll88fjg-libgsf-1.14.44-dev/lib/pkgconfig/libgsf-1.pc' includedir to output /nix/store/znzyq5jjlmfpka9pqiy7jy8jfll88fjg-libgsf-1.14.44-dev
gzipping man pages under /nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44/lib  /nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44/bin
patching script interpreter paths in /nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znzyq5jjlmfpka9pqiy7jy8jfll88fjg-libgsf-1.14.44-dev/lib
patching script interpreter paths in /nix/store/znzyq5jjlmfpka9pqiy7jy8jfll88fjg-libgsf-1.14.44-dev
/nix/store/j60ydj7n79v5ka2hf0hwbi6qa553524s-libgsf-1.14.44
```
