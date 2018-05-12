From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Sat, 12 May 2018 13:00:30 +0000
Message-ID: <40081.c388553678@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-388553678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=427de692-0b00-4e17-b0da-2cf9fe7130b9)

Attempted: mkvtoolnix-cli

Partial log (click to expand)
```
shrinking /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/bin/mkvmerge
shrinking /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/bin/mkvinfo
shrinking /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/bin/mkvextract
shrinking /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/bin/mkvpropedit
gzipping man pages under /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0/bin
patching script interpreter paths in /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0
checking for references to /build in /nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0...
/nix/store/div8xl5v0h5wnnqiar904z69vp40qsz3-mkvtoolnix-23.0.0
```
