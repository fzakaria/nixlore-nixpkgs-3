From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.18.0 -> 2.19.0
Date: Thu, 28 Jun 2018 04:40:46 +0000
Message-ID: <42703.c400908801@nixpkgs.nixlore.dev>
In-Reply-To: <42703@nixpkgs.nixlore.dev>
References: <42703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42703#issuecomment-400908801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42703&attempt_id=4c1af362-df65-41fd-9c9e-1c4221df164f)

Attempted: i2pd

Partial log (click to expand)
```
g++ -o i2pd obj/daemon/i2pd.o obj/daemon/HTTPServer.o obj/daemon/Daemon.o obj/daemon/I2PControl.o obj/daemon/UnixDaemon.o obj/daemon/UPnP.o libi2pd.a libi2pdclient.a  -lcrypto -lssl -lz -lboost_system -lboost_date_time -lboost_filesystem -lboost_program_options -lpthread -lminiupnpc
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0
shrinking /nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0/bin/i2pd
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0/bin
patching script interpreter paths in /nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0
checking for references to /build in /nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0...
/nix/store/v2sp25givk6f1r4kf1b0m48a2l7lkdsh-i2pd-2.19.0
```
