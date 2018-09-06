From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: revert last update
Date: Thu, 06 Sep 2018 13:13:45 +0000
Message-ID: <46151.c419088174@nixpkgs.nixlore.dev>
In-Reply-To: <46151@nixpkgs.nixlore.dev>
References: <46151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46151#issuecomment-419088174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46151&attempt_id=978c39ac-d1cc-4ecf-a899-f9342fdcafb4)

Attempted: cryptsetup

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i88y2f56j4c7hizh6206v00lgvfsqj4g-cryptsetup-2.0.3-dev/lib
patching script interpreter paths in /nix/store/i88y2f56j4c7hizh6206v00lgvfsqj4g-cryptsetup-2.0.3-dev
checking for references to /build in /nix/store/i88y2f56j4c7hizh6206v00lgvfsqj4g-cryptsetup-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xn69jmk6qxl1slhp8mxnr1y9cwkgdjw5-cryptsetup-2.0.3-man
gzipping man pages under /nix/store/xn69jmk6qxl1slhp8mxnr1y9cwkgdjw5-cryptsetup-2.0.3-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xn69jmk6qxl1slhp8mxnr1y9cwkgdjw5-cryptsetup-2.0.3-man
checking for references to /build in /nix/store/xn69jmk6qxl1slhp8mxnr1y9cwkgdjw5-cryptsetup-2.0.3-man...
/nix/store/3vv81qmzmnbg4rwb9vxx4x3nljya4x9m-cryptsetup-2.0.3
```
