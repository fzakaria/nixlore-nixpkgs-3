From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Thu, 23 Aug 2018 23:14:57 +0000
Message-ID: <45352.c415602496@nixpkgs.nixlore.dev>
In-Reply-To: <45352@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#issuecomment-415602496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45352&attempt_id=3bd2e893-e91e-4575-98e7-d4dcae2a2ae9)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/bin/.gvimtutor-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/bin/.vimtutor-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/pscp0gr3ym4h0xrba4wmr2ag3lb4nvjs-python-2.7.15/bin/python"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/n389g29bhw3662g23pn73jlyvr09sc6c-vim_configurable-8.1.0146
```
