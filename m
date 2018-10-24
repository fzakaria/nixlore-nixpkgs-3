From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-bug: init at 0.4.0
Date: Wed, 24 Oct 2018 10:19:03 +0000
Message-ID: <48924.c432600184@nixpkgs.nixlore.dev>
In-Reply-To: <48924@nixpkgs.nixlore.dev>
References: <48924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48924#issuecomment-432600184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48924&attempt_id=cec2c0eb-c18a-4c46-8b26-8623724d88d5)

Attempted: gitAndTools.git-bug

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin
shrinking /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin/bin/git-bug
gzipping man pages under /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin/bin
patching script interpreter paths in /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin
checking for references to /build in /nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/g1ni55f1lh159wlikbdl52kxg9mia0k4-git-bug-0.4.0-bin
```
