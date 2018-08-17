From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180716 -> 20180805
Date: Fri, 17 Aug 2018 11:39:51 +0000
Message-ID: <45244.c413839196@nixpkgs.nixlore.dev>
In-Reply-To: <45244@nixpkgs.nixlore.dev>
References: <45244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45244#issuecomment-413839196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45244&attempt_id=dc91a36e-052b-4dbe-89a8-7f30218b0478)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8l8sqnc31ihrbwad8pcnc4mjwygp7ffh-closure-compiler-20180805
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8l8sqnc31ihrbwad8pcnc4mjwygp7ffh-closure-compiler-20180805/bin
patching script interpreter paths in /nix/store/8l8sqnc31ihrbwad8pcnc4mjwygp7ffh-closure-compiler-20180805
checking for references to /build in /nix/store/8l8sqnc31ihrbwad8pcnc4mjwygp7ffh-closure-compiler-20180805...
/nix/store/8l8sqnc31ihrbwad8pcnc4mjwygp7ffh-closure-compiler-20180805
```
