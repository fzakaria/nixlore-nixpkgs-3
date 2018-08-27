From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.6 -> 4.0.0
Date: Mon, 27 Aug 2018 13:32:22 +0000
Message-ID: <45592.c416227736@nixpkgs.nixlore.dev>
In-Reply-To: <45592@nixpkgs.nixlore.dev>
References: <45592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45592#issuecomment-416227736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45592&attempt_id=dd169163-8fbb-4cd6-a207-d57022292904)

Attempted: gmsh

Partial log (click to expand)
```
-- Installing: /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0/share/doc/gmsh/demos/struct/struct.geo
-- Installing: /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0/share/man/man1/gmsh.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0
shrinking /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0/bin/gmsh
gzipping man pages under /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0/bin
patching script interpreter paths in /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0
checking for references to /build in /nix/store/rs19fk1zvmxs2aqcgyr7hpslshsdyhz2-gmsh-4.0.0...
```
