From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 08:52:00 +0000
Message-ID: <43329.c404094614@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404094614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=890efff2-b798-4afc-9702-b76541172447)

Attempted: olm

Partial log (click to expand)
```
ln -s libolm.so.2.3.0 /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0/lib/libolm.so.2
ln -s libolm.so.2.3.0 /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0/lib/libolm.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0
shrinking /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0/lib/libolm.so.2.3.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0/lib
patching script interpreter paths in /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0
checking for references to /build in /nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0...
/nix/store/sax4wr47l4lp8rp6vjj4szwyjdidn5p4-olm-2.3.0
```
