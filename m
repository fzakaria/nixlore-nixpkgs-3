From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim plugins: fix for multiple clang outputs, use clang 6.0
Date: Sun, 25 Nov 2018 14:38:15 +0000
Message-ID: <47171.c441445219@nixpkgs.nixlore.dev>
In-Reply-To: <47171@nixpkgs.nixlore.dev>
References: <47171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47171#issuecomment-441445219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47171&attempt_id=cd11f3aa-0797-4009-a0d9-031a6d070fee)

Attempted: vimPlugins.clang_complete, vimPlugins.clighter8, vimPlugins.haskell-vim

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svh15r7wpxx7sfmzw86wj4sc3qn91phz-vimplugin-clighter8-2018-07-25
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/svh15r7wpxx7sfmzw86wj4sc3qn91phz-vimplugin-clighter8-2018-07-25
checking for references to /build in /nix/store/svh15r7wpxx7sfmzw86wj4sc3qn91phz-vimplugin-clighter8-2018-07-25...
/nix/store/jay4qy5fg7y78p8v5v8pf9dlbfvhzzlj-vimplugin-clang_complete-2018-09-19
/nix/store/svh15r7wpxx7sfmzw86wj4sc3qn91phz-vimplugin-clighter8-2018-07-25
/nix/store/azid8nhfvn2yap9r31hg16brj2l5bav3-vimplugin-haskell-vim-2018-05-22
```
