From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: build with gcc6
Date: Thu, 08 Mar 2018 22:09:47 +0000
Message-ID: <36515.c371641731@nixpkgs.nixlore.dev>
In-Reply-To: <36515@nixpkgs.nixlore.dev>
References: <36515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36515#issuecomment-371641731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36515&attempt_id=86418614-84e5-41e4-beb0-7345d25020d5)

Partial log (click to expand)
```
shrinking /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/bin/d8
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/lib  /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/bin
patching script interpreter paths in /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232
checking for references to /build in /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232...
shrinking RPATHs of ELF executables and libraries in /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232
shrinking /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/lib/libv8.so
shrinking /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/bin/d8
shrinking /nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232/bin/mksnapshot
/nix/store/zr817iiq153fc1r9whai7l0ng571vkr2-v8-5.4.232
```
