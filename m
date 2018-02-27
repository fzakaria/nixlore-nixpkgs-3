From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-gitgutter: 2017-11-01 -> 2018-02-26
Date: Tue, 27 Feb 2018 15:07:08 +0000
Message-ID: <35838.c368908670@nixpkgs.nixlore.dev>
In-Reply-To: <35838@nixpkgs.nixlore.dev>
References: <35838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35838#issuecomment-368908670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35838&attempt_id=dbb3212f-13c2-4bf7-b6e0-d8b6c618696d)

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5r2myxnb2k22h17v8v787qm5f7cwxdbs-vimplugin-vim-gitgutter-2018-02-26
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5r2myxnb2k22h17v8v787qm5f7cwxdbs-vimplugin-vim-gitgutter-2018-02-26
/nix/store/5r2myxnb2k22h17v8v787qm5f7cwxdbs-vimplugin-vim-gitgutter-2018-02-26/share/vim-plugins/vim-gitgutter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/5r2myxnb2k22h17v8v787qm5f7cwxdbs-vimplugin-vim-gitgutter-2018-02-26...
/nix/store/5r2myxnb2k22h17v8v787qm5f7cwxdbs-vimplugin-vim-gitgutter-2018-02-26
```
