From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.17 -> 2.0.17.1
Date: Wed, 11 Jul 2018 04:33:18 +0000
Message-ID: <43317.c404042110@nixpkgs.nixlore.dev>
In-Reply-To: <43317@nixpkgs.nixlore.dev>
References: <43317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43317#issuecomment-404042110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43317&attempt_id=d2d5cd2f-ce1f-4f10-8798-b1362b04a6f4)

Attempted: uwsgi

Partial log (click to expand)
```
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1
shrinking /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1/bin/uwsgi
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1/lib  /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1/bin
patching script interpreter paths in /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1
checking for references to /build in /nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1...
/nix/store/xsp88l8x7shk3md0rip5a4ps3m2p22bm-uwsgi-2.0.17.1
```
