From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 12:33:08 +0000
Message-ID: <40920.c390973106@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-390973106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40920&attempt_id=d9862387-0c85-43a9-a16c-fb78ff3824a1)

Attempted: vim_configurable

Partial log (click to expand)
```
Try 'basename --help' for more information.
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/bin/gvimtutor: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
head: error writing 'standard output': Broken pipe
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001...
/nix/store/3i6ghp533b3wi2r4190abwlz8g4p44q9-vim_configurable-8.1.0001
```
