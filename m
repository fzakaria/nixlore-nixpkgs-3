From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: 0.97 -> 0.98
Date: Sat, 20 Oct 2018 16:49:18 +0000
Message-ID: <48727.c431598135@nixpkgs.nixlore.dev>
In-Reply-To: <48727@nixpkgs.nixlore.dev>
References: <48727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48727#issuecomment-431598135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48727&attempt_id=2f855b63-86ba-46f9-aa30-dcfe5bb09e3a)

Attempted: factor-lang

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98
shrinking /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98/lib/factor/extra/elf/a.elf
shrinking /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98/lib/factor/factor
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98/lib  /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98/bin
patching script interpreter paths in /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98
checking for references to /build in /nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98...
/nix/store/11af179jbzc02ssl09z4r2wqbp0d3qr3-factor-lang-0.98
```
