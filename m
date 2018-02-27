From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwpg: 0.3.0 -> 0.3.2
Date: Tue, 27 Feb 2018 06:20:24 +0000
Message-ID: <35816.c368760344@nixpkgs.nixlore.dev>
In-Reply-To: <35816@nixpkgs.nixlore.dev>
References: <35816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35816#issuecomment-368760344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35816&attempt_id=a1d5223c-5555-4ef0-bb27-a16e7872a9fc)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2
shrinking /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2/bin/wpg2svg
shrinking /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2/bin/wpg2raw
shrinking /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2/lib/libwpg-0.3.so.3.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2/lib  /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2/bin
patching script interpreter paths in /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2
checking for references to /build in /nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2...
/nix/store/v6fk763cgrpmrmj48j7v2bay2ysnccdr-libwpg-0.3.2
```
