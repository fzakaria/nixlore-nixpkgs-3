From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Sat, 17 Nov 2018 23:13:10 +0000
Message-ID: <50450.c439654550@nixpkgs.nixlore.dev>
In-Reply-To: <50450@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#issuecomment-439654550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50450&attempt_id=02a05345-a345-44c8-a114-bb23544afadd)

Attempted: brave

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12/bin/brave
gzipping man pages under /nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12/bin
patching script interpreter paths in /nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12
/nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12/opt/brave.com/brave/cron/brave-browser: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12...
/nix/store/13yjjfvl5ncm92sm7avh74ndg5bbwcsm-brave-0.56.12
```
