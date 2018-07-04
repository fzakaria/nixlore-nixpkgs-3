From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180614 -> 20180623
Date: Wed, 04 Jul 2018 23:19:30 +0000
Message-ID: <43054.c402570851@nixpkgs.nixlore.dev>
In-Reply-To: <43054@nixpkgs.nixlore.dev>
References: <43054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43054#issuecomment-402570851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43054&attempt_id=d8e4fa0f-2eeb-438c-921b-4f8b662114f4)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623/bin
patching script interpreter paths in /nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623
/nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
/nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623...
/nix/store/3h3wzqkqdascah2gcjj661rs7n1r2xd4-chirp-daily-20180623
```
