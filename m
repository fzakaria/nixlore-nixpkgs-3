From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Mon, 07 May 2018 08:34:18 +0000
Message-ID: <40081.c386997423@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-386997423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=417fb77e-677f-4212-9b9d-024ff580e644)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0/bin/mkvextract
shrinking /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0/bin/mkvinfo
shrinking /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0/bin/mkvmerge
gzipping man pages under /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0/bin
patching script interpreter paths in /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0
checking for references to /build in /nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0...
postPatchMkspecs
/nix/store/hnfd46ivhianh5vf77drp9zkhzwyas5n-mkvtoolnix-23.0.0
```
