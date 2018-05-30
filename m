From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Wed, 30 May 2018 07:52:51 +0000
Message-ID: <40920.c393065338@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-393065338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40920&attempt_id=e3e8eba2-3403-4d0c-873d-be04d2c78e68)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python"
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001...
/nix/store/azvwcm4fy9ng848ydha3wlw4zvwk6344-vim_configurable-8.1.0001
```
