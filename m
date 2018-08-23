From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim_configurable: fix darwin build with guiSupport
Date: Thu, 23 Aug 2018 22:51:31 +0000
Message-ID: <45352.c415596199@nixpkgs.nixlore.dev>
In-Reply-To: <45352@nixpkgs.nixlore.dev>
References: <45352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45352#issuecomment-415596199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45352&attempt_id=ffd26b26-7979-4b2c-bd4b-8dc11bbcbb91)

Attempted: vim_configurable

Partial log (click to expand)
```
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146/bin/.gvimtutor-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146/bin/.vimtutor-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146...
/nix/store/9gs73x8w1syqrqafi3vibpsdvdwkq8b6-vim_configurable-8.1.0146
```
