From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.2 -> 3.6.8
Date: Sun, 08 Apr 2018 02:19:26 +0000
Message-ID: <38587.c379513797@nixpkgs.nixlore.dev>
In-Reply-To: <38587@nixpkgs.nixlore.dev>
References: <38587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38587#issuecomment-379513797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38587&attempt_id=4ba13efd-249e-4d06-ac73-bd136754ae80)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8
shrinking /nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8/bin/clipgrab
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8/bin
patching script interpreter paths in /nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8
checking for references to /build in /nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8...
/nix/store/kfhvy0bznm0ha2zcphnf1j6by2qgl1d7-clipgrab-3.6.8
```
