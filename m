From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 18:19:07 +0000
Message-ID: <45970.c418172711@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418172711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=312dbf6b-8f82-437b-9184-47936b0a42d5)

Attempted: skawarePackages.nsss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vv77zw9dfbv0afwvpkvg87v4rhyg482n-nsss-0.0.1.0-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vv77zw9dfbv0afwvpkvg87v4rhyg482n-nsss-0.0.1.0-doc
checking for references to /build in /nix/store/vv77zw9dfbv0afwvpkvg87v4rhyg482n-nsss-0.0.1.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/rmiwa073pkccxbdv4rh82m2c4kqj0xcl-nsss-0.0.1.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rmiwa073pkccxbdv4rh82m2c4kqj0xcl-nsss-0.0.1.0
checking for references to /build in /nix/store/rmiwa073pkccxbdv4rh82m2c4kqj0xcl-nsss-0.0.1.0...
Checking for remaining source files
/nix/store/gnnjvzbsfsl346gx6mxmk4hydr9g1d2n-nsss-0.0.1.0-bin
```
