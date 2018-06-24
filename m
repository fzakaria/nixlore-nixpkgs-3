From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180611 -> 20180614
Date: Sun, 24 Jun 2018 13:27:17 +0000
Message-ID: <42525.c399756501@nixpkgs.nixlore.dev>
In-Reply-To: <42525@nixpkgs.nixlore.dev>
References: <42525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42525#issuecomment-399756501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42525&attempt_id=419d208a-054d-4583-b802-fb007dd7fefc)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614/bin
patching script interpreter paths in /nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614
/nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
/nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614...
/nix/store/bs201vgyl17das6b14sfynwzxvicn01d-chirp-daily-20180614
```
