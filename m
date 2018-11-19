From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Mon, 19 Nov 2018 21:56:20 +0000
Message-ID: <48960.c440055903@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#issuecomment-440055903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48960&attempt_id=0d995e63-64bb-4d82-8c33-e34a26f82138)

Attempted: fmt

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrpnlaqqzmyl8kkchl6yfigrm2n5z021-fmt-5.2.1/lib
patching script interpreter paths in /nix/store/xrpnlaqqzmyl8kkchl6yfigrm2n5z021-fmt-5.2.1
checking for references to /build in /nix/store/xrpnlaqqzmyl8kkchl6yfigrm2n5z021-fmt-5.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/b61mcp9pbzyv5q6n87851hdprzqgx5fp-fmt-5.2.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b61mcp9pbzyv5q6n87851hdprzqgx5fp-fmt-5.2.1-dev/lib
patching script interpreter paths in /nix/store/b61mcp9pbzyv5q6n87851hdprzqgx5fp-fmt-5.2.1-dev
checking for references to /build in /nix/store/b61mcp9pbzyv5q6n87851hdprzqgx5fp-fmt-5.2.1-dev...
/nix/store/xrpnlaqqzmyl8kkchl6yfigrm2n5z021-fmt-5.2.1
```
