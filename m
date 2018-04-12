From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: correct propagation of NIX_BUILD_CORES
Date: Thu, 12 Apr 2018 22:04:50 +0000
Message-ID: <38869.c380958432@nixpkgs.nixlore.dev>
In-Reply-To: <38869@nixpkgs.nixlore.dev>
References: <38869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38869#issuecomment-380958432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38869&attempt_id=cd9047c7-7f01-4a82-8d23-d19da4111442)

Attempted: rustc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yyaf8lp2mvqls2flyb8nspg5s1mlpam3-rustc-1.25.0-man
gzipping man pages under /nix/store/yyaf8lp2mvqls2flyb8nspg5s1mlpam3-rustc-1.25.0-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yyaf8lp2mvqls2flyb8nspg5s1mlpam3-rustc-1.25.0-man
checking for references to /build in /nix/store/yyaf8lp2mvqls2flyb8nspg5s1mlpam3-rustc-1.25.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hyxpgwsibyaa3g81gfzk8mqpszcca0i9-rustc-1.25.0-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hyxpgwsibyaa3g81gfzk8mqpszcca0i9-rustc-1.25.0-doc
checking for references to /build in /nix/store/hyxpgwsibyaa3g81gfzk8mqpszcca0i9-rustc-1.25.0-doc...
/nix/store/s92vr5q33vry5caipwi2lsqz6zdf9g7c-rustc-1.25.0
```
