From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Sun, 19 Aug 2018 21:06:25 +0000
Message-ID: <45352.c414155915@nixpkgs.nixlore.dev>
In-Reply-To: <45352@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#issuecomment-414155915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45352&attempt_id=250fa57e-6f05-4010-8957-389f9b30b8f5)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/bin/.gvimtutor-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/acbsqlqwlslqxxmihvcr2hi6rp07jfjb-python-2.7.15/bin/python"
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146...
/nix/store/apsv8a0xkp7xq8q6fibxf9qxzry9ykm8-vim_configurable-8.1.0146
```
