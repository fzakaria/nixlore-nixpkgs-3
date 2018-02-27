From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-gitgutter: 2017-11-01 -> 2018-02-26
Date: Tue, 27 Feb 2018 12:35:03 +0000
Message-ID: <35838.c368859444@nixpkgs.nixlore.dev>
In-Reply-To: <35838@nixpkgs.nixlore.dev>
References: <35838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35838#issuecomment-368859444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35838&attempt_id=60d1a8ec-382e-4327-b565-901d12d7b1fc)

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s2k8i2ap03yixfxfq3vdfjrcfarkszb6-vimplugin-vim-gitgutter-2018-02-26
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/s2k8i2ap03yixfxfq3vdfjrcfarkszb6-vimplugin-vim-gitgutter-2018-02-26
/nix/store/s2k8i2ap03yixfxfq3vdfjrcfarkszb6-vimplugin-vim-gitgutter-2018-02-26/share/vim-plugins/vim-gitgutter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-vimplugin-vim-gitgutter-2018-02-26.drv-0 in /nix/store/s2k8i2ap03yixfxfq3vdfjrcfarkszb6-vimplugin-vim-gitgutter-2018-02-26...
/nix/store/s2k8i2ap03yixfxfq3vdfjrcfarkszb6-vimplugin-vim-gitgutter-2018-02-26
```
