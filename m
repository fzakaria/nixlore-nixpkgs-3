From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: unpin from old lua 5.1
Date: Sat, 19 May 2018 15:13:11 +0000
Message-ID: <40749.c390411518@nixpkgs.nixlore.dev>
In-Reply-To: <40749@nixpkgs.nixlore.dev>
References: <40749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40749#issuecomment-390411518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40749&attempt_id=2c1dad3d-9975-4b27-a645-301cdd2a8f9f)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/share/vim/vim80/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/share/vim/vim80/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/share/vim/vim80/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/share/vim/vim80/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python"
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655/share/vim/vim80/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655...
/nix/store/j5lbb5d2vs8za9xc9vck3phak0vp6yvg-vim_configurable-8.0.1655
```
