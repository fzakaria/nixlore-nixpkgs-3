From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: 2.1.3 -> 3.0.0
Date: Mon, 03 Sep 2018 22:46:53 +0000
Message-ID: <45976.c418201756@nixpkgs.nixlore.dev>
In-Reply-To: <45976@nixpkgs.nixlore.dev>
References: <45976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45976#issuecomment-418201756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45976&attempt_id=a4da60a9-aa95-4c1e-a151-43f2d2ba4487)

Attempted: imv

Partial log (click to expand)
```
install -D -m 0644 files/imv_config /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0/etc/imv_config
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0
shrinking /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0/bin/imv
gzipping man pages under /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0/bin
patching script interpreter paths in /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0
checking for references to /build in /nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0...
/nix/store/xmskm3znbsk7m46g3ds0z79jdmdc7fbj-imv-3.0.0
```
