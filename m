From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.0.1 -> 12.1.1
Date: Tue, 23 Oct 2018 15:06:48 +0000
Message-ID: <48886.c432286208@nixpkgs.nixlore.dev>
In-Reply-To: <48886@nixpkgs.nixlore.dev>
References: <48886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48886#issuecomment-432286208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48886&attempt_id=c83888a2-4711-41b6-b10d-f5ecbcc6ae96)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/bin/tapestat
shrinking /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/lib/sa/sadc
gzipping man pages under /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/lib  /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/bin
patching script interpreter paths in /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1
/nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1...
/nix/store/8q36qljsixsrn4d4qaqxwswbjwqj15sy-sysstat-12.1.1
```
