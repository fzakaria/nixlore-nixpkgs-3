From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: init at 2.2.0
Date: Sun, 28 Jan 2018 23:45:56 +0000
Message-ID: <34285.r92071056@nixpkgs.nixlore.dev>
In-Reply-To: <34285@nixpkgs.nixlore.dev>
References: <34285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34285#pullrequestreview-92071056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34285)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0
shrinking /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0/lib/libduktaped.so.202.20200
shrinking /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0/lib/libduktape.so.202.20200
shrinking /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0/bin/duk
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0/lib  /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0/bin
patching script interpreter paths in /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0
checking for references to /build in /nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0...
/nix/store/bd31f56w5r3b2zldg7wkfzxb7c3p3m62-duktape-2.2.0
```
