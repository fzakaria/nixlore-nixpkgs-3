From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 12:35:00 +0000
Message-ID: <40920.c390973588@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-390973588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40920&attempt_id=8019bf66-fa8d-4e79-9570-9cefa9c8b72e)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python"
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001...
/nix/store/b1qa158dbkiygmy9jagx5k4yj5nmvwzh-vim_configurable-8.1.0001
```
