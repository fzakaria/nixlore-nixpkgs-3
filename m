From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180623 -> 20180707
Date: Wed, 11 Jul 2018 17:52:46 +0000
Message-ID: <43372.c404256483@nixpkgs.nixlore.dev>
In-Reply-To: <43372@nixpkgs.nixlore.dev>
References: <43372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43372#issuecomment-404256483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43372&attempt_id=d38d838d-15ae-4f28-aa47-736c191fa7f8)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707/bin
patching script interpreter paths in /nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707
/nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
/nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707...
/nix/store/5m7bbvvhyrcd5yp7f4g6iq98ll25dxcq-chirp-daily-20180707
```
