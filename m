From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.2.3 -> 2.3.1
Date: Sat, 10 Nov 2018 07:38:03 +0000
Message-ID: <50139.c437565310@nixpkgs.nixlore.dev>
In-Reply-To: <50139@nixpkgs.nixlore.dev>
References: <50139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50139#issuecomment-437565310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50139&attempt_id=8166c02b-573d-4e92-a86a-c25fa0b29ead)

Attempted: cheat

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1
gzipping man pages under /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1/lib  /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1/bin
patching script interpreter paths in /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1
checking for references to /build in /nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1...
wrapping `/nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1/bin/cheat'...
/nix/store/z4znz89xcd0263s56xxw962096layng0-cheat-2.3.1
```
