From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwpg: 0.3.0 -> 0.3.2
Date: Tue, 27 Feb 2018 06:29:39 +0000
Message-ID: <35816.c368761858@nixpkgs.nixlore.dev>
In-Reply-To: <35816@nixpkgs.nixlore.dev>
References: <35816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35816#issuecomment-368761858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35816&attempt_id=e0930232-3221-4e8e-b7e5-a8351d79262b)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libwpg-0.3.2.drv-0/libwpg-0.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2
shrinking /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2/bin/wpg2raw
shrinking /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2/bin/wpg2svg
shrinking /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2/lib/libwpg-0.3.so.3.0.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2/lib  /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2/bin 
patching script interpreter paths in /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2
checking for references to /tmp/nix-build-libwpg-0.3.2.drv-0 in /nix/store/fy1rzjb6d204ca4063ymw4n5gcrnh7hp-libwpg-0.3.2...
```
