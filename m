From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 21:29:25 +0000
Message-ID: <41320.c393686651@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393686651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=0f0ec32e-a722-43c1-8d56-eaf455781b0b)

Attempted: libbsd

Partial log (click to expand)
```
/nix/store/l28y6zy1qfiqhpcs37kvclabj066a8v7-coreutils-8.29/bin/install -c  -D nbtool_config.h /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/include/compat/nbtool_config.h
--- /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/lib/libnbcompat.a ---
/nix/store/l28y6zy1qfiqhpcs37kvclabj066a8v7-coreutils-8.29/bin/install -c  -D -m 444 libnbcompat.a /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/lib/libnbcompat.a
--- /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/share/compat/defs.mk ---
/nix/store/l28y6zy1qfiqhpcs37kvclabj066a8v7-coreutils-8.29/bin/install -c  -D defs.mk /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/share/compat/defs.mk
--- includes ---
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2/lib
patching script interpreter paths in /nix/store/r7wk5jrf54vkni76x36vjrycdj2nx9xq-bsd-compat-netbsd-7.1.2
```
