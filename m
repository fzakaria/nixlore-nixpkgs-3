From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: unpin from old lua 5.1
Date: Sun, 20 May 2018 20:07:06 +0000
Message-ID: <40749.c390507849@nixpkgs.nixlore.dev>
In-Reply-To: <40749@nixpkgs.nixlore.dev>
References: <40749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40749#issuecomment-390507849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40749&attempt_id=526cfd0a-ec28-40ce-bb00-4c4f3b5a3755)

Attempted: vim_configurable

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/10f4qxb00wk9j6cicd9h1qzwqgnc36ji-python-2.7.14/bin/python"
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/qyxnvzj369jjg52si560qpr1la65j27s-vim_configurable-8.1.0001
```
