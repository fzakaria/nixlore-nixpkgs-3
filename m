From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 24.0.0 -> 25.0.0
Date: Fri, 13 Jul 2018 07:47:05 +0000
Message-ID: <43463.c404754690@nixpkgs.nixlore.dev>
In-Reply-To: <43463@nixpkgs.nixlore.dev>
References: <43463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43463#issuecomment-404754690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43463&attempt_id=f3e2421d-3dc2-4037-b2f3-de3916a7e8c8)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0/bin/mkvextract
shrinking /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0/bin/mkvinfo
shrinking /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0/bin/mkvmerge
gzipping man pages under /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0/bin
patching script interpreter paths in /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0
checking for references to /build in /nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0...
postPatchMkspecs
/nix/store/qjc4nbx2m913dy4wn8c1hagxd5sy00f1-mkvtoolnix-25.0.0
```
