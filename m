From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.10.9 -> 2.12.3
Date: Mon, 19 Nov 2018 19:27:35 +0000
Message-ID: <50772.c440012840@nixpkgs.nixlore.dev>
In-Reply-To: <50772@nixpkgs.nixlore.dev>
References: <50772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50772#issuecomment-440012840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50772&attempt_id=34df3922-1069-4bb8-821d-89116c988fdf)

Attempted: gede

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3
shrinking /nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3/bin/.gede-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3/bin
patching script interpreter paths in /nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3
checking for references to /build in /nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3...
postPatchMkspecs
/nix/store/9x54nnvrrchmgs3gcnwwd8lfz5cwvc82-gede-2.12.3
```
