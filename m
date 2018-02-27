From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.14 -> 4.15
Date: Tue, 27 Feb 2018 15:54:45 +0000
Message-ID: <35877.c368925962@nixpkgs.nixlore.dev>
In-Reply-To: <35877@nixpkgs.nixlore.dev>
References: <35877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35877#issuecomment-368925962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35877&attempt_id=7e2d38d1-2ccc-495d-a647-98917c25180d)

Partial log (click to expand)
```
	install -d -m 755 /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15/share/man/"$i" || exit $?; \
	install -m 644 "$i"/* /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15/share/man/"$i" || exit $?; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15
gzipping man pages under /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15
checking for references to /tmp/nix-build-man-pages-4.15.drv-0 in /nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15...
/nix/store/d4h58nr7nm7ymibxra4i03xsx4mxf0hz-man-pages-4.15
```
