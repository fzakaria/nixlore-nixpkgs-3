From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Wed, 30 May 2018 07:39:46 +0000
Message-ID: <40920.c393061803@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-393061803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40920&attempt_id=bc52bf76-9f97-4aef-b844-93a3adb32af0)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001/bin/gvimtutor: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001...
/nix/store/za5xymm6hzll89apifwn3kjjblgjj8rr-vim_configurable-8.1.0001
```
