From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.85.0 -> 0.86.0
Date: Mon, 19 Nov 2018 20:37:45 +0000
Message-ID: <50779.c440033553@nixpkgs.nixlore.dev>
In-Reply-To: <50779@nixpkgs.nixlore.dev>
References: <50779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50779#issuecomment-440033553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50779&attempt_id=61d52e16-3b49-400d-970f-b98dfb9b95ff)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0
shrinking /nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0/bin/flow
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0/bin
patching script interpreter paths in /nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0
checking for references to /build in /nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0...
/nix/store/0w57i3nh1w1xyfmr8rx3mx0bcd2shrmy-flow-0.86.0
```
