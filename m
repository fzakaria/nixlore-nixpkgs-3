From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sabyenc: init at 2.3.3
Date: Sat, 28 Jul 2018 03:51:18 +0000
Message-ID: <44152.c408580271@nixpkgs.nixlore.dev>
In-Reply-To: <44152@nixpkgs.nixlore.dev>
References: <44152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44152#issuecomment-408580271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44152&attempt_id=8c00ecad-a8e3-48f2-9f8a-a4cad825e096)

Attempted: python2.pkgs.sabyenc, python3.pkgs.sabyenc

The following builds were skipped because they don't evaluate on aarch64-linux: sabnzbd

Partial log (click to expand)
```
/build/sabyenc-3.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5
shrinking /nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5/lib/python3.6/site-packages/sabyenc.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5/lib
patching script interpreter paths in /nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5
checking for references to /build in /nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5...
/nix/store/pbdz2ns50ayai7jl82l4v7ljz9ml2c63-python2.7-sabyenc-3.3.5
/nix/store/j2zx8b96i17nx3rshshnb8rc3vdyic1q-python3.6-sabyenc-3.3.5
```
