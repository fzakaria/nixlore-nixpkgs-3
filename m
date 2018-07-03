From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.4 -> 18.5
Date: Tue, 03 Jul 2018 21:45:30 +0000
Message-ID: <42946.c402301039@nixpkgs.nixlore.dev>
In-Reply-To: <42946@nixpkgs.nixlore.dev>
References: <42946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42946#issuecomment-402301039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42946&attempt_id=39a7c376-1448-4fce-b687-552c5a40af5f)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5
shrinking /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5/bin/snd
gzipping man pages under /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5/bin
patching script interpreter paths in /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5
checking for references to /build in /nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5...
/nix/store/yv1d12mfh384087sd9yql3nhj71720lz-snd-18.5
```
