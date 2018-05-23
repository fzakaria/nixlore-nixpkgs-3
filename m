From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan: 0.144 -> 0.145
Date: Wed, 23 May 2018 04:55:24 +0000
Message-ID: <40963.c391220087@nixpkgs.nixlore.dev>
In-Reply-To: <40963@nixpkgs.nixlore.dev>
References: <40963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40963#issuecomment-391220087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40963&attempt_id=385b3f76-fb67-4a45-9bad-d4ad73cc1f1b)

Attempted: pan

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145
shrinking /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145/bin/.pan-wrapped
gzipping man pages under /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145/bin
patching script interpreter paths in /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145
checking for references to /build in /nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145...
/nix/store/55877nnd158791f69in516c55lw1dk6i-pan-0.145
```
