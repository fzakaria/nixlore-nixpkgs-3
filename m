From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: init at 0.6.0
Date: Tue, 20 Feb 2018 22:15:43 +0000
Message-ID: <35226.c367139584@nixpkgs.nixlore.dev>
In-Reply-To: <35226@nixpkgs.nixlore.dev>
References: <35226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35226#issuecomment-367139584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35226&attempt_id=37c56667-59b7-466d-93db-8a5332984344)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virglrenderer-0.6.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0
shrinking /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0/bin/virgl_test_server
shrinking /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0/lib/libvirglrenderer.so.0.2.0
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0/lib  /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0/bin
patching script interpreter paths in /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0
checking for references to /build in /nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0...
/nix/store/68g8ws82y3pxaamph9z8f3arkp7p5y1j-virglrenderer-0.6.0
```
