From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.2 -> 3.6.3
Date: Thu, 09 Aug 2018 00:25:49 +0000
Message-ID: <44781.c411597115@nixpkgs.nixlore.dev>
In-Reply-To: <44781@nixpkgs.nixlore.dev>
References: <44781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44781#issuecomment-411597115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44781&attempt_id=b86447d6-8e55-46c6-a597-afb9410261a8)

Attempted: geos

Partial log (click to expand)
```
make[1]: Leaving directory '/build/geos-3.6.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3
shrinking /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3/lib/libgeos_c.so.1.10.3
shrinking /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3/lib/libgeos-3.6.3.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3/lib  /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3/bin
patching script interpreter paths in /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3
/nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/21n5xf8y2jzm3v03imllpswcl6dh2i1b-geos-3.6.3...
```
