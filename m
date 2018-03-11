From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Sun, 11 Mar 2018 19:07:51 +0000
Message-ID: <36822.c372140328@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372140328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36822&attempt_id=bc5ef5e0-c5b2-464f-8b9a-0bf483200ba9)

Attempted: rush

Partial log (click to expand)
```
shrinking /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/sbin/rush
shrinking /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/bin/rushwho
shrinking /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/bin/rushlast
gzipping man pages under /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/bin  /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/sbin
patching script interpreter paths in /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8
checking for references to /build in /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8...
moving /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/sbin/* to /nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8/bin
/nix/store/4jlkh0dvcm4bbihkwz3sa4k2qr3bpbjn-rush-1.8
```
