From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.6 -> 2.6.1
Date: Fri, 17 Aug 2018 04:49:06 +0000
Message-ID: <45184.c413756632@nixpkgs.nixlore.dev>
In-Reply-To: <45184@nixpkgs.nixlore.dev>
References: <45184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45184#issuecomment-413756632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45184&attempt_id=c4b65b1e-9ef9-4389-a5b5-e416e828f953)

Attempted: mnemosyne

Partial log (click to expand)
```
/build/Mnemosyne-2.6.1
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1/lib  /nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1/bin
patching script interpreter paths in /nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1
checking for references to /build in /nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1...
wrapping `/nix/store/r3arfff9gix704r8ws0px31b14nnhffh-mnemosyne-2.6.1/bin/mnemosyne'...
postPatchMkspecs
```
