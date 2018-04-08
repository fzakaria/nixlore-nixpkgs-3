From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.27.1 -> 0.28.3
Date: Sun, 08 Apr 2018 01:42:32 +0000
Message-ID: <38585.c379512173@nixpkgs.nixlore.dev>
In-Reply-To: <38585@nixpkgs.nixlore.dev>
References: <38585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38585#issuecomment-379512173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38585&attempt_id=c7c55cea-1b90-4799-aa8e-0a67500a4163)

Attempted: cmark

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3
shrinking /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3/lib/libcmark.so.0.28.3
shrinking /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3/bin/cmark
gzipping man pages under /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3/lib  /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3/bin
patching script interpreter paths in /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3
checking for references to /build in /nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3...
/nix/store/maar5mhmzhrnip1jv9w421wijmwlbh0x-cmark-0.28.3
```
