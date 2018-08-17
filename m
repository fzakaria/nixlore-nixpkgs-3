From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3a -> 2.2.4
Date: Fri, 17 Aug 2018 12:45:29 +0000
Message-ID: <45253.c413854059@nixpkgs.nixlore.dev>
In-Reply-To: <45253@nixpkgs.nixlore.dev>
References: <45253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45253#issuecomment-413854059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45253&attempt_id=8735ce3e-dfba-4483-b452-ff7c3ca06f47)

Attempted: discount

Partial log (click to expand)
```
/nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4/include
#/nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4
shrinking /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4/bin/markdown
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4/lib  /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4/bin
patching script interpreter paths in /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4
checking for references to /build in /nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4...
/nix/store/9x59daxfwln02z2000syhh9wrizmdr5j-discount-2.2.4
```
