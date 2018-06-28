From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Thu, 28 Jun 2018 23:31:57 +0000
Message-ID: <42747.c401203510@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401203510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=de2f31c5-e143-46aa-a948-742f8012da26)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/l9gp62yz89ac06y7rbcdn6rpizmdjbps-llvm-6.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python2.7"
/nix/store/l9gp62yz89ac06y7rbcdn6rpizmdjbps-llvm-6.0.1-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python2.7"
/nix/store/l9gp62yz89ac06y7rbcdn6rpizmdjbps-llvm-6.0.1-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/r99pik3abzrizbka8906ccs7vj837356-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/l9gp62yz89ac06y7rbcdn6rpizmdjbps-llvm-6.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/zy0ad6ymqwrj59jyskvl5n07ppsffj9s-llvm-6.0.1-lib
shrinking /nix/store/zy0ad6ymqwrj59jyskvl5n07ppsffj9s-llvm-6.0.1-lib/lib/libLLVM-6.0.so
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zy0ad6ymqwrj59jyskvl5n07ppsffj9s-llvm-6.0.1-lib/lib
patching script interpreter paths in /nix/store/zy0ad6ymqwrj59jyskvl5n07ppsffj9s-llvm-6.0.1-lib
checking for references to /build in /nix/store/zy0ad6ymqwrj59jyskvl5n07ppsffj9s-llvm-6.0.1-lib...
```
