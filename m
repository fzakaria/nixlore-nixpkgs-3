From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.7 -> 18.8
Date: Tue, 23 Oct 2018 14:48:52 +0000
Message-ID: <48882.c432278615@nixpkgs.nixlore.dev>
In-Reply-To: <48882@nixpkgs.nixlore.dev>
References: <48882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48882#issuecomment-432278615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48882&attempt_id=35c72999-79b7-40ac-bb88-51c3a3f57dea)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8
shrinking /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8/bin/snd
gzipping man pages under /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8/bin
patching script interpreter paths in /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8
checking for references to /build in /nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8...
/nix/store/vqa4055vl17jyyisb3x0sxnrjpr3vzzd-snd-18.8
```
