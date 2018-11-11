From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 17:37:07 +0000
Message-ID: <49685.c437689046@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437689046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49685&attempt_id=c9ac53a0-2b63-4a40-920d-2e7879ccbf94)

Attempted: brave

Partial log (click to expand)
```
installing
warning: working around a Linux kernel bug by creating a hole of 2007040 bytes in ‘/nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave/opt/brave.com/brave/brave’
post-installation fixup
gzipping man pages under /nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave/bin
patching script interpreter paths in /nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave
/nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave/opt/brave.com/brave/cron/brave-browser: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave...
/nix/store/cigarm8w6nmpkl5skjrjkjlsfmjqxy3a-brave
```
