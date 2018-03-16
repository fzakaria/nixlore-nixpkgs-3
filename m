From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.0
Date: Fri, 16 Mar 2018 13:36:05 +0000
Message-ID: <37171.c373714887@nixpkgs.nixlore.dev>
In-Reply-To: <37171@nixpkgs.nixlore.dev>
References: <37171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37171#issuecomment-373714887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37171&attempt_id=bd93d390-8a42-452e-8c48-79b64afb2f22)

Attempted: dehydrated

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0/bin
patching script interpreter paths in /nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0
/nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0...
/nix/store/csylqk1njb72xwkgd0xj8bgpzz0x0jpm-dehydrated-0.6.0
```
