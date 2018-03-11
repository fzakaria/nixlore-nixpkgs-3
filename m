From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torque: fix build with gcc7
Date: Sun, 11 Mar 2018 18:22:44 +0000
Message-ID: <36820.c372136857@nixpkgs.nixlore.dev>
In-Reply-To: <36820@nixpkgs.nixlore.dev>
References: <36820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36820#issuecomment-372136857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36820&attempt_id=3de864e4-d7e5-425c-89e7-1e1391a380c7)

Attempted: torque

Partial log (click to expand)
```
gzipping man pages under /nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/lib  /nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/bin
patching script interpreter paths in /nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10
/nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/bin/torque.setup: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/bin/pbs_mkdirs: interpreter directive changed from "/bin/sh                                     " to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/bin/pbs-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10/bin/nqs2pbs: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10...
/nix/store/rn3khijw6fcyrks7gdj7lhgxczms9i64-torque-4.2.10
```
