From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.7 -> 18.8
Date: Tue, 23 Oct 2018 14:50:07 +0000
Message-ID: <48882.c432279125@nixpkgs.nixlore.dev>
In-Reply-To: <48882@nixpkgs.nixlore.dev>
References: <48882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48882#issuecomment-432279125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48882&attempt_id=e6ca13dc-7b32-401e-9ebf-6898a7d0a7d7)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8
shrinking /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8/bin/snd
gzipping man pages under /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8/bin
patching script interpreter paths in /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8
checking for references to /build in /nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8...
/nix/store/q03yirbz41h4ypg2sv832cdwa4y6hgg0-snd-18.8
```
