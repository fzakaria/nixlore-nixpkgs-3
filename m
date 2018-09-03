From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: 2.1.3 -> 3.0.0
Date: Mon, 03 Sep 2018 18:19:16 +0000
Message-ID: <45976.c418172740@nixpkgs.nixlore.dev>
In-Reply-To: <45976@nixpkgs.nixlore.dev>
References: <45976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45976#issuecomment-418172740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45976&attempt_id=29d1341c-05a2-4347-9106-95bc76226955)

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
