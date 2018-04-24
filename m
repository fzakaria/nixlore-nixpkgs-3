From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: replace default ftNix patch with sources from vim-nix
Date: Tue, 24 Apr 2018 21:14:36 +0000
Message-ID: <39436.c384082282@nixpkgs.nixlore.dev>
In-Reply-To: <39436@nixpkgs.nixlore.dev>
References: <39436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39436#issuecomment-384082282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39436&attempt_id=7146d91c-dd20-4933-949c-1cdda59ac6a6)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/share/vim/vim80/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655/bin/gvimtutor: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655...
/nix/store/dy2vlkvblmafdmfkh3qxw9s0iix919h0-vim_configurable-8.0.1655
```
