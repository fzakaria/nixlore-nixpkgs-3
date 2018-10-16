From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.7 -> 2.8
Date: Tue, 16 Oct 2018 17:10:39 +0000
Message-ID: <48574.c430319152@nixpkgs.nixlore.dev>
In-Reply-To: <48574@nixpkgs.nixlore.dev>
References: <48574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48574#issuecomment-430319152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48574&attempt_id=1768b71f-e92b-476c-aefb-ee2f9b41c2de)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2avf6lcllbhyr9pdh89s2jjslm29m6s5-tmux-2.8/bin
patching script interpreter paths in /nix/store/2avf6lcllbhyr9pdh89s2jjslm29m6s5-tmux-2.8
checking for references to /build in /nix/store/2avf6lcllbhyr9pdh89s2jjslm29m6s5-tmux-2.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/5abhlzdm5wx44gkxywrjrbjpqcljgjas-tmux-2.8-man
gzipping man pages under /nix/store/5abhlzdm5wx44gkxywrjrbjpqcljgjas-tmux-2.8-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5abhlzdm5wx44gkxywrjrbjpqcljgjas-tmux-2.8-man
checking for references to /build in /nix/store/5abhlzdm5wx44gkxywrjrbjpqcljgjas-tmux-2.8-man...
/nix/store/2avf6lcllbhyr9pdh89s2jjslm29m6s5-tmux-2.8
```
