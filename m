From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Sat, 01 Sep 2018 21:31:35 +0000
Message-ID: <44074.c417888341@nixpkgs.nixlore.dev>
In-Reply-To: <44074@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#issuecomment-417888341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44074&attempt_id=545b7463-3a8c-41ad-ae7f-0ba378d63cef)

Attempted: qcomicbook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1
shrinking /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1/bin/qcomicbook
gzipping man pages under /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1/bin
patching script interpreter paths in /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1
checking for references to /build in /nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/gi1x1najf3ahfx37ym35550zfxf7c96q-qcomicbook-0.9.1
```
