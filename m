From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: 4.0.2 -> 4.0.3
Date: Mon, 12 Nov 2018 22:50:08 +0000
Message-ID: <50289.c438056659@nixpkgs.nixlore.dev>
In-Reply-To: <50289@nixpkgs.nixlore.dev>
References: <50289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50289#issuecomment-438056659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50289&attempt_id=4663a851-5fe7-4ae4-b1f4-cd0eb84be538)

Attempted: libcec

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3
shrinking /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3/lib/libcec.so.4.0.3
shrinking /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3/bin/cecc-client-4.0.3
shrinking /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3/bin/cec-client-4.0.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3/lib  /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3/bin
patching script interpreter paths in /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3
checking for references to /build in /nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3...
/nix/store/4y0r3wrkkb5chk3r0simni201rl5nbcf-libcec-4.0.3
```
