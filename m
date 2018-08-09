From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 1.0.4 -> 1.0.5
Date: Thu, 09 Aug 2018 00:25:31 +0000
Message-ID: <44782.c411597067@nixpkgs.nixlore.dev>
In-Reply-To: <44782@nixpkgs.nixlore.dev>
References: <44782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44782#issuecomment-411597067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44782&attempt_id=93c823d8-7c02-4f20-ac3a-02e3ad818c38)

Attempted: fribidi

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73wz0b9jn8zvd7nxb0ma99ivdhf37qsk-fribidi-1.0.5/lib  /nix/store/73wz0b9jn8zvd7nxb0ma99ivdhf37qsk-fribidi-1.0.5/bin
patching script interpreter paths in /nix/store/73wz0b9jn8zvd7nxb0ma99ivdhf37qsk-fribidi-1.0.5
checking for references to /build in /nix/store/73wz0b9jn8zvd7nxb0ma99ivdhf37qsk-fribidi-1.0.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/wi9z686lwvw3r9rd62wrlxx931gi17rp-fribidi-1.0.5-devdoc
gzipping man pages under /nix/store/wi9z686lwvw3r9rd62wrlxx931gi17rp-fribidi-1.0.5-devdoc/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wi9z686lwvw3r9rd62wrlxx931gi17rp-fribidi-1.0.5-devdoc
checking for references to /build in /nix/store/wi9z686lwvw3r9rd62wrlxx931gi17rp-fribidi-1.0.5-devdoc...
/nix/store/73wz0b9jn8zvd7nxb0ma99ivdhf37qsk-fribidi-1.0.5
```
