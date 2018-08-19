From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-qml: init at 2018-07-22
Date: Sun, 19 Aug 2018 11:14:56 +0000
Message-ID: <45310.c414120455@nixpkgs.nixlore.dev>
In-Reply-To: <45310@nixpkgs.nixlore.dev>
References: <45310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45310#issuecomment-414120455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45310&attempt_id=57d0176d-8f01-4f14-a28a-e9350e59ddf9)

Attempted: vimPlugins.vim-qml

Partial log (click to expand)
```
source root is vim-qml-8af43da
patching sources
configuring
building
installing
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/la4b2k0rf2gkdhvbi909xgy8k2znschz-vimplugin-vim-qml-2018-07-22
/nix/store/la4b2k0rf2gkdhvbi909xgy8k2znschz-vimplugin-vim-qml-2018-07-22/share/vim-plugins/vim-qml/bin/update_contributors.sh: interpreter directive changed from "/bin/sh" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/sh"
/nix/store/la4b2k0rf2gkdhvbi909xgy8k2znschz-vimplugin-vim-qml-2018-07-22
```
