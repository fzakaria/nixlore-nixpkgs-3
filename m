From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.1.2.1 -> 3.1.3.1
Date: Fri, 27 Apr 2018 20:13:16 +0000
Message-ID: <39440.c385081706@nixpkgs.nixlore.dev>
In-Reply-To: <39440@nixpkgs.nixlore.dev>
References: <39440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39440#issuecomment-385081706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39440&attempt_id=cb939927-e040-4e78-b7bd-01554d91e39b)

Attempted: electrum-ltc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1/lib  /nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1/bin
patching script interpreter paths in /nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1
checking for references to /build in /nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1...
wrapping `/nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1/bin/electrum-ltc'...
running install tests
postPatchMkspecs
/nix/store/53bg85cg6gaaachd1a3v9lqx67gi3xpq-electrum-ltc-3.1.3.1
```
