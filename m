From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Sun, 19 Aug 2018 21:02:25 +0000
Message-ID: <45352.c414155649@nixpkgs.nixlore.dev>
In-Reply-To: <45352@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#issuecomment-414155649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45352&attempt_id=3d96b6aa-74cb-48d3-bdc8-a5570a8bc81d)

Attempted: vim_configurable

Partial log (click to expand)
```
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146/bin/.gvimtutor-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146/bin/.vimtutor-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146...
/nix/store/qjlpi2g5v2sf3ciqffaxvgj1alzfqls0-vim_configurable-8.1.0146
```
