From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 12:30:45 +0000
Message-ID: <41894.c399426545@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399426545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=eb192620-b2e8-4d17-bd25-a56471b8c568)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8/lib  /nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8/bin
patching script interpreter paths in /nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8
checking for references to /build in /nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8...
wrapping `/nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8/bin/jrnl'...
/nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8
/nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1
/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15
```
