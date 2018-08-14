From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfan: Add darwin support
Date: Tue, 14 Aug 2018 08:21:09 +0000
Message-ID: <45008.c412793257@nixpkgs.nixlore.dev>
In-Reply-To: <45008@nixpkgs.nixlore.dev>
References: <45008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45008#issuecomment-412793257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45008&attempt_id=23759a86-87ee-489f-be3c-b4bddb12fd33)

Attempted: gfan

Partial log (click to expand)
```
ln -s gfan gfan_list
ln -s gfan gfan_version
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2
shrinking /nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2/bin/gfan
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2/bin
patching script interpreter paths in /nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2
checking for references to /build in /nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2...
/nix/store/yrgb0vha8szdfg4rill1add63ld3l9gk-gfan-0.6.2
```
