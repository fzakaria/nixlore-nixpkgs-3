From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.10.9 -> 2.12.3
Date: Mon, 19 Nov 2018 19:27:23 +0000
Message-ID: <50772.c440012778@nixpkgs.nixlore.dev>
In-Reply-To: <50772@nixpkgs.nixlore.dev>
References: <50772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50772#issuecomment-440012778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50772&attempt_id=7429d845-fa26-47a2-a71f-b27e5ba71faf)

Attempted: gede

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3
shrinking /nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3/bin/.gede-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3/bin
patching script interpreter paths in /nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3
checking for references to /build in /nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3...
postPatchMkspecs
/nix/store/h8h5amqr8b3ijldn5knk1pblkw7c9z62-gede-2.12.3
```
