From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: unpin from old lua 5.1
Date: Sat, 19 May 2018 15:05:08 +0000
Message-ID: <40749.c390411012@nixpkgs.nixlore.dev>
In-Reply-To: <40749@nixpkgs.nixlore.dev>
References: <40749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40749#issuecomment-390411012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40749&attempt_id=333229cd-eed3-45bb-85fd-38d2b8a72a3f)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/share/vim/vim80/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655/bin/gvimtutor: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655...
/nix/store/xpafpgylq737q5rrz16zsycq1k3r71r1-vim_configurable-8.0.1655
```
