From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casync: init at 2-152-ge4a3c5e
Date: Mon, 25 Jun 2018 01:37:22 +0000
Message-ID: <42541.c399807115@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541#issuecomment-399807115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42541&attempt_id=f7514014-bcb8-4850-81e3-771fba204ee9)

Attempted: casync

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e
shrinking /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e/bin/casync
shrinking /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e/lib/casync/protocols/casync-http
gzipping man pages under /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e/lib  /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e/bin
patching script interpreter paths in /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e
checking for references to /build in /nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e...
/nix/store/15bvxcj009bn5nficnvwhnp2s6kjcd5x-casync-2-152-ge4a3c5e
```
