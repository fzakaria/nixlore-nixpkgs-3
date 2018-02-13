From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomodifytags: init at 2017-12-14
Date: Tue, 13 Feb 2018 13:56:41 +0000
Message-ID: <33429.c365273602@nixpkgs.nixlore.dev>
In-Reply-To: <33429@nixpkgs.nixlore.dev>
References: <33429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33429#issuecomment-365273602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33429&attempt_id=cac41f89-a718-4530-a2ac-621929d9f228)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hzwzy0j1r7q49j48yvrzagv31jsr0gin-gomodifytags-unstable-2017-12-14-bin/bin
patching script interpreter paths in /nix/store/hzwzy0j1r7q49j48yvrzagv31jsr0gin-gomodifytags-unstable-2017-12-14-bin
checking for references to /build in /nix/store/hzwzy0j1r7q49j48yvrzagv31jsr0gin-gomodifytags-unstable-2017-12-14-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/j5gfzyfmv7w1viyi69hq4k71dg86k0w9-gomodifytags-unstable-2017-12-14
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/j5gfzyfmv7w1viyi69hq4k71dg86k0w9-gomodifytags-unstable-2017-12-14
checking for references to /build in /nix/store/j5gfzyfmv7w1viyi69hq4k71dg86k0w9-gomodifytags-unstable-2017-12-14...
/nix/store/hzwzy0j1r7q49j48yvrzagv31jsr0gin-gomodifytags-unstable-2017-12-14-bin
```
