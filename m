From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNUstep Darwin build failure
Date: Mon, 04 Jan 2016 04:31:27 +0000
Message-ID: <12125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12125
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OSX 10.10.6.

Can't build `ghc-7.10.2` using latest nixpkgs.

``` bash
config.status: creating filesystem.sh
config.status: creating filesystem.csh
config.status: executing default commands
building
make flags: SHELL=/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash    
Thanks.  All is ready: type 'make install' to install gnustep-make.
installing
install flags: install SHELL=/nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42/bin/bash   PREFIX=$(out) 
Creating system tools directory: /nix/store/m1xsn5mfmnn8a992n8c1k0na0dqab0is-gnustep-make-2.6.7/bin
Creating makefile directories in: /nix/store/m1xsn5mfmnn8a992n8c1k0na0dqab0is-gnustep-make-2.6.7/Library/GNUstep/Makefiles
Installing GNUstep configuration file in /Library/GNUstep/GNUstep.conf
mkdir: cannot create directory '/Library/GNUstep': Permission denied
/nix/store/jiwdg4gvlvkigk3dkzpxyxhnr2i2y7y5-coreutils-8.24/bin/install: cannot create regular file '/Library/GNUstep/GNUstep.conf': No such file or directory
GNUmakefile:188: recipe for target 'install' failed
make: *** [install] Error 1
builder for ‘/nix/store/lb424iq2rk2g292nmpdx1i97y75fx78c-gnustep-make-2.6.7.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/477wafznncpshw8h9myxplc4r25s7jzv-SecurityTool-55115.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/dla0xkjx4rd671mmmh5jbwpglfcplcmz-hex-0.1.2’
cannot build derivation ‘/nix/store/xbnp95pgmfs9n1z5xxf4qs0vb3cbsz95-x509-system-1.6.3.drv’: 1 dependencies couldn't be built
killing process 26787
cannot build derivation ‘/nix/store/g5n8x7f8b26c24r2n46lw1apn2pqp3dx-ghc-7.10.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/g5n8x7f8b26c24r2n46lw1apn2pqp3dx-ghc-7.10.2.drv’ failed
/Users/dmj/.nix-profile/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12125
