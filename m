From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qvim, vim_configurable: get rid of composableDerivation
Date: Sat, 21 Jul 2018 12:08:20 +0000
Message-ID: <43886.c406792378@nixpkgs.nixlore.dev>
In-Reply-To: <43886@nixpkgs.nixlore.dev>
References: <43886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43886#issuecomment-406792378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43886&attempt_id=685a9728-7733-4bee-a05a-5b44d3ce34a9)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python"
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146...
/nix/store/zx4x3awlz1i6j33hxwhykdppdidx109v-vim_configurable-8.1.0146
```
