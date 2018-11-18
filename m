From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Sun, 18 Nov 2018 23:48:09 +0000
Message-ID: <50645.c439737279@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-439737279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=daf25d79-085b-4cb7-8e93-a9c8ec585dc5)

Attempted: python36Packages.ase

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/lib  /nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin
patching script interpreter paths in /nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0
checking for references to /build in /nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase-run'...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase-info'...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase-gui'...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase-db'...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase-build'...
wrapping `/nix/store/brbhn5dak7kmkak4x31dmm89iir0lyz7-python3.6-ase-3.17.0/bin/ase'...
```
