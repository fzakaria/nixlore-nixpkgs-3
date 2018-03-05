From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: init at 0.16.1
Date: Mon, 05 Mar 2018 07:21:55 +0000
Message-ID: <36327.c370330739@nixpkgs.nixlore.dev>
In-Reply-To: <36327@nixpkgs.nixlore.dev>
References: <36327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36327#issuecomment-370330739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36327&attempt_id=d77ce83b-1f1f-45f6-b4d7-a8cb7a66796c)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/freedroidrpg-0.16.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1
shrinking /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1/bin/freedroidRPG
gzipping man pages under /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1/bin
patching script interpreter paths in /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1
checking for references to /build in /nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1...
/nix/store/jg73s45np7259r8bayy0dpacwd4xyff0-freedroidrpg-0.16.1
```
