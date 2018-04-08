From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: init at 1.0.0
Date: Sun, 08 Apr 2018 07:43:33 +0000
Message-ID: <38602.c379528583@nixpkgs.nixlore.dev>
In-Reply-To: <38602@nixpkgs.nixlore.dev>
References: <38602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38602#issuecomment-379528583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38602&attempt_id=eb53b925-495f-4f09-944c-f956b86c8e06)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash PREFIX=/nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0 PKG_CONFIG=/nix/store/hx2ffj2h39afkx12va9xpvvynywpr4rb-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0
shrinking /nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0/bin/pspg
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0/bin
patching script interpreter paths in /nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0
checking for references to /build in /nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0...
/nix/store/sr3mm2imdhn541nm5z5v2bih8f1mys5l-pspg-1.0.0
```
