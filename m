From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropwatch: init at 1.5
Date: Thu, 01 Nov 2018 15:37:41 +0000
Message-ID: <49593.c435081446@nixpkgs.nixlore.dev>
In-Reply-To: <49593@nixpkgs.nixlore.dev>
References: <49593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49593#issuecomment-435081446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49593&attempt_id=d7c3430e-39a2-4293-93f6-a10a8acdcb1b)

Attempted: dropwatch

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5
shrinking /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5/bin/dropwatch
gzipping man pages under /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5/bin
patching script interpreter paths in /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5
checking for references to /build in /nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5...
/nix/store/ncj6pmlisakncjn7mr0bc7d1k6zzgd87-dropwatch-1.5
```
