From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180815 -> 20180906
Date: Tue, 25 Sep 2018 14:26:16 +0000
Message-ID: <47323.c424365023@nixpkgs.nixlore.dev>
In-Reply-To: <47323@nixpkgs.nixlore.dev>
References: <47323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47323#issuecomment-424365023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47323&attempt_id=781a40c0-a3f1-420c-b993-058f4525e941)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906/bin
patching script interpreter paths in /nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906
/nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906...
/nix/store/j4z37fk5scswjgn58135kk8plz2x3a1v-chirp-daily-20180906
```
