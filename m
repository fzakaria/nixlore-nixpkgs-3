From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180319 -> 20180402
Date: Fri, 20 Apr 2018 14:32:04 +0000
Message-ID: <39253.c383115237@nixpkgs.nixlore.dev>
In-Reply-To: <39253@nixpkgs.nixlore.dev>
References: <39253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39253#issuecomment-383115237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39253&attempt_id=5599f40e-fa8f-41b5-a577-b913fd5745d4)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3wc4mrdda5w4ia8glvd6499jzqxli5d3-closure-compiler-20180402
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wc4mrdda5w4ia8glvd6499jzqxli5d3-closure-compiler-20180402/bin
patching script interpreter paths in /nix/store/3wc4mrdda5w4ia8glvd6499jzqxli5d3-closure-compiler-20180402
checking for references to /build in /nix/store/3wc4mrdda5w4ia8glvd6499jzqxli5d3-closure-compiler-20180402...
/nix/store/3wc4mrdda5w4ia8glvd6499jzqxli5d3-closure-compiler-20180402
```
