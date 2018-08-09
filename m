From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: Add `wrapGAppsHook` for GTK 3
Date: Thu, 09 Aug 2018 07:38:36 +0000
Message-ID: <44645.c411666627@nixpkgs.nixlore.dev>
In-Reply-To: <44645@nixpkgs.nixlore.dev>
References: <44645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44645#issuecomment-411666627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44645&attempt_id=eb204465-586a-4034-88aa-e07457f867f0)

Attempted: vim_configurable

Partial log (click to expand)
```
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/bin/.gvimtutor-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
head: error writing 'standard output': Broken pipe
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/share/vim/vim81/tools/demoserver.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/bin/python"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yv29f5flkxv59lsmq5n5x8jl8xskv5lf-vim_configurable-8.1.0146...
```
