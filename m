From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdbusmenu-qt: 0.9.3+14 -> 0.9.3+16
Date: Fri, 19 Oct 2018 20:24:53 +0000
Message-ID: <48724.c431488471@nixpkgs.nixlore.dev>
In-Reply-To: <48724@nixpkgs.nixlore.dev>
References: <48724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48724#issuecomment-431488471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48724&attempt_id=35b6baf4-5963-43c8-b1a3-9fd33345d84e)

Attempted: heaptrack, kcachegrind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin
patching script interpreter paths in /nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1
/nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin/memprof2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin/dprof2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin/pprof2calltree: interpreter directive changed from "/usr/bin/env php" to "/nix/store/w79yyc3y8hknj1p4gx9qwlnkgk19v809-php-7.2.11/bin/php"
/nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin/op2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1/bin/hotshot2calltree: interpreter directive changed from "/var/empty/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/h9487wvdr3mifxaia8lv8p39z4wf3r77-kcachegrind-18.08.1...
postPatchMkspecs
postPatchMkspecs
```
