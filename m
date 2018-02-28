From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 17.8 -> 18.1
Date: Wed, 28 Feb 2018 04:16:37 +0000
Message-ID: <36025.c369116371@nixpkgs.nixlore.dev>
In-Reply-To: <36025@nixpkgs.nixlore.dev>
References: <36025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36025#issuecomment-369116371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36025&attempt_id=8589940b-9a7e-4c59-8cd1-1c58ef72d27d)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1
shrinking /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1/bin/snd
gzipping man pages under /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1/bin 
patching script interpreter paths in /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1
checking for references to /tmp/nix-build-snd-18.1.drv-0 in /nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1...
/nix/store/h2s0m8v39bj1z84habnkrxidkip0vmbr-snd-18.1
```
