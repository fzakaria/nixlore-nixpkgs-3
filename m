From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Fri, 04 May 2018 13:49:31 +0000
Message-ID: <39923.c386607191@nixpkgs.nixlore.dev>
In-Reply-To: <39923@nixpkgs.nixlore.dev>
References: <39923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39923#issuecomment-386607191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39923&attempt_id=9124a0be-14e1-4ec6-a77e-1321697a37d7)

Attempted: glogg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4
shrinking /nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4/bin/glogg
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4/bin
patching script interpreter paths in /nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4
checking for references to /build in /nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4...
postPatchMkspecs
/nix/store/zv0wn7wlw87q2jm355rbcnnc6zk7ykvz-glogg-1.1.4
```
