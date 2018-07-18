From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_volume=5Fkey:_0.3.10_=E2=86=92_0.3.11?=
Date: Wed, 18 Jul 2018 12:23:48 +0000
Message-ID: <43709.c405912343@nixpkgs.nixlore.dev>
In-Reply-To: <43709@nixpkgs.nixlore.dev>
References: <43709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43709#issuecomment-405912343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43709&attempt_id=7fff54e9-07ab-47ee-83c9-2216f6e7ace7)

Attempted: volume_key

Partial log (click to expand)
```
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9bsanc3m6dyk48xs38yzi2fcn41m0p2p-volume_key-0.3.11-dev
checking for references to /build in /nix/store/9bsanc3m6dyk48xs38yzi2fcn41m0p2p-volume_key-0.3.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/clvx1ssczah3sqp9f2wmfxqg5dclasi4-volume_key-0.3.11-py
shrinking /nix/store/clvx1ssczah3sqp9f2wmfxqg5dclasi4-volume_key-0.3.11-py/lib/python3.6/site-packages/_volume_key.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clvx1ssczah3sqp9f2wmfxqg5dclasi4-volume_key-0.3.11-py/lib
patching script interpreter paths in /nix/store/clvx1ssczah3sqp9f2wmfxqg5dclasi4-volume_key-0.3.11-py
checking for references to /build in /nix/store/clvx1ssczah3sqp9f2wmfxqg5dclasi4-volume_key-0.3.11-py...
/nix/store/6s4m9rfdc3a5qq93igm5bdprhhb96qwj-volume_key-0.3.11
```
