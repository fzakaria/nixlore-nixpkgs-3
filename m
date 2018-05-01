From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guake: 3.2.0 -> 3.2.1
Date: Tue, 01 May 2018 13:51:45 +0000
Message-ID: <39774.c385675371@nixpkgs.nixlore.dev>
In-Reply-To: <39774@nixpkgs.nixlore.dev>
References: <39774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39774#issuecomment-385675371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39774&attempt_id=829e0a7e-a362-48ec-8698-2cc443ba6b0a)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1/lib  /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1/bin
patching script interpreter paths in /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1
checking for references to /build in /nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1...
wrapping `/nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1/bin/.guake-wrapped'...
/nix/store/8h9ckrz9cwnyk8rnlyqsnka7sw3npa8f-guake-3.2.1
```
