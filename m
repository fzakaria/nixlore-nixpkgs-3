From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-recent: 1.0.3 -> 1.0.4
Date: Thu, 22 Mar 2018 18:45:57 +0000
Message-ID: <37645.c375417097@nixpkgs.nixlore.dev>
In-Reply-To: <37645@nixpkgs.nixlore.dev>
References: <37645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37645#issuecomment-375417097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37645&attempt_id=50fa28ec-e20a-462b-b761-78e0010b868e)

Attempted: gitAndTools.git-recent

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lm40ay7zsaa5nvmab07ldw534nn3mbi3-git-recent-1.0.4/bin
patching script interpreter paths in /nix/store/lm40ay7zsaa5nvmab07ldw534nn3mbi3-git-recent-1.0.4
/nix/store/lm40ay7zsaa5nvmab07ldw534nn3mbi3-git-recent-1.0.4/bin/.git-recent-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/lm40ay7zsaa5nvmab07ldw534nn3mbi3-git-recent-1.0.4
```
