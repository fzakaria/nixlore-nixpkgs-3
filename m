From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.3 -> 18.4
Date: Tue, 05 Jun 2018 22:58:02 +0000
Message-ID: <41507.c394886707@nixpkgs.nixlore.dev>
In-Reply-To: <41507@nixpkgs.nixlore.dev>
References: <41507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41507#issuecomment-394886707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41507&attempt_id=6e176e58-3a1c-4131-912f-c93c828cd857)

Attempted: snd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4
shrinking /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4/bin/snd
gzipping man pages under /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4/bin
patching script interpreter paths in /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4
checking for references to /build in /nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4...
/nix/store/8q2dcly1qhjzg4zp8hbmja5nvlkfxdmn-snd-18.4
```
