From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotwell: fails to compile
Date: Tue, 24 Nov 2015 13:57:49 +0000
Message-ID: <11245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11245
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/0v618xy13glbmfd4v3gcgknv1d9vf37j-shotwell-0.20.2’
unpacking sources
unpacking source archive /nix/store/694wz88m70zrry0l75zcypjmr5mlfkh6-shotwell-0.20.2.tar.xz
source root is shotwell-0.20.2
patching sources
configuring
patching script interpreter paths in .
./configure: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/gb2dwphbdjk56h0lbbyma32rlid022ad-bash-4.3-p42/bin/bash "
./chkver: interpreter directive changed from " /bin/bash" to "/nix/store/gb2dwphbdjk56h0lbbyma32rlid022ad-bash-4.3-p42/bin/bash  "
configure flags: --prefix=/nix/store/0v618xy13glbmfd4v3gcgknv1d9vf37j-shotwell-0.20.2 --disable-gsettings-convert-install 
Detected libGPhoto 2.5.x - using 2.5-aware code path.
Configured.  Type 'make' to build, 'make install' to install.
building
make flags: SHELL=/nix/store/gb2dwphbdjk56h0lbbyma32rlid022ad-bash-4.3-p42/bin/bash    
Package gudev-1.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gudev-1.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gudev-1.0' found
Makefile:723: recipe for target 'valacheck' failed
make: *** [valacheck] Error 1
builder for ‘/nix/store/i2kvjr6kyhw7r4wdxb23gdqms34a0gfy-shotwell-0.20.2.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11245
