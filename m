From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: replace default ftNix patch with sources from vim-nix
Date: Tue, 24 Apr 2018 21:14:19 +0000
Message-ID: <39436.c384082195@nixpkgs.nixlore.dev>
In-Reply-To: <39436@nixpkgs.nixlore.dev>
References: <39436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39436#issuecomment-384082195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39436&attempt_id=daae1f99-97c5-4651-bb2d-76374daa34fd)

Attempted: vim_configurable

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/share/vim/vim80/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python"
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0kxj34b5ix1f5y264di4v2gy468fimlj-vim_configurable-8.0.1655
```
