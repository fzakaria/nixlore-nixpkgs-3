From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.14 -> 2.15
Date: Fri, 07 Sep 2018 01:58:58 +0000
Message-ID: <46258.c419296231@nixpkgs.nixlore.dev>
In-Reply-To: <46258@nixpkgs.nixlore.dev>
References: <46258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46258#issuecomment-419296231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46258&attempt_id=5e091524-5a52-4d4a-908d-c40250ebbf0a)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15
shrinking /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15/lib/libmpdclient.so.2.15
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15/lib
patching script interpreter paths in /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15
checking for references to /build in /nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15...
/nix/store/9wmij9www3yxah8yxipkz5zz8725v8y7-libmpdclient-2.15
```
