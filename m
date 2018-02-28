From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkvtoolnix: 20.0.0. -> 21.0.0
Date: Wed, 28 Feb 2018 23:45:42 +0000
Message-ID: <36145.c369423502@nixpkgs.nixlore.dev>
In-Reply-To: <36145@nixpkgs.nixlore.dev>
References: <36145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36145#issuecomment-369423502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36145&attempt_id=bd2351ff-bfb4-48dd-ba2a-fab482fd1225)

Partial log (click to expand)
```
shrinking /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0/bin/mkvextract
shrinking /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0/bin/mkvinfo
shrinking /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0/bin/mkvmerge
gzipping man pages under /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0/bin
patching script interpreter paths in /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0
checking for references to /build in /nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0...
postPatchMkspecs
/nix/store/izdzym90c2daclh66gs2r73nr3vq54qp-mkvtoolnix-21.0.0
```
