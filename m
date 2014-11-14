From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New error for python 3.4 and pastebinit
Date: Fri, 14 Nov 2014 19:57:02 +0000
Message-ID: <4986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4986
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building /nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1
unpacking sources
unpacking source archive /nix/store/iidyh1hbx28baj49zpn40p8iirnsrifi-pastebinit-1.4.1.tar.bz2
source root is pastebinit-1.4.1
patching sources
configuring
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages
stripping (with flags -S) in  /nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin 
strip:/nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin/pastebinit: File format not recognized
patching ELF executables and libraries
/nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin/pastebinit
not an ELF executable
patching script interpreter paths
/nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin/pastebinit: interpreter directive changed from "/usr/bin/python3" to "/nix/store/c4vxfd06bb65i74pwkdixwh2pgcaajxk-python3-3.4.2/bin/python3  "
/nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin/pastebinit
wrapping `/nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/bin/pastebinit'...
/nix/store/kypc8kqdpv359q6ir46ia9zg5mqcr0bg-hook/nix-support/setup-hook: line 67: /nix/store/k5hr7qm2brpp390ymydz82n8hiwwk9nm-python3.4-pastebinit-1.4.1/lib/python3.4/site-packages/python3.4-pastebinit-1.4.1-nix-python-propagated-native-build-inputs.pth: No such file or directory
builder for ‘/nix/store/2d6g8l56wpl0mp0s94x1dwcj52snhmwp-python3.4-pastebinit-1.4.1.drv’ failed with exit code 1
```

http://hydra.nixos.org/build/16906801/log/raw

cc @ielectric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4986
