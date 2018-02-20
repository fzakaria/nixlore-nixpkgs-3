From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds vim-rooter plugin
Date: Tue, 20 Feb 2018 08:53:09 +0000
Message-ID: <35165.c366909013@nixpkgs.nixlore.dev>
In-Reply-To: <35165@nixpkgs.nixlore.dev>
References: <35165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35165#issuecomment-366909013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35165&attempt_id=bfacc7cb-0691-4d4c-b535-b954683a8743)

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p3f6vpx4kk83r51n69bhx6xdjcgmxcsy-vimplugin-vim-rooter-2017-11-20
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/p3f6vpx4kk83r51n69bhx6xdjcgmxcsy-vimplugin-vim-rooter-2017-11-20
/nix/store/p3f6vpx4kk83r51n69bhx6xdjcgmxcsy-vimplugin-vim-rooter-2017-11-20/share/vim-plugins/vim-rooter/test/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/p3f6vpx4kk83r51n69bhx6xdjcgmxcsy-vimplugin-vim-rooter-2017-11-20...
/nix/store/p3f6vpx4kk83r51n69bhx6xdjcgmxcsy-vimplugin-vim-rooter-2017-11-20
```
