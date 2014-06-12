From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package: flashrom - update your bios from NixOS
Date: Thu, 12 Jun 2014 11:14:30 +0000
Message-ID: <2916.c45879339@nixpkgs.nixlore.dev>
In-Reply-To: <2916@nixpkgs.nixlore.dev>
References: <2916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2916#issuecomment-45879339
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install phase fails:

```
make[1]: Leaving directory `/tmp/nix-build-flashrom-0.9.7.drv-0/flashrom-0.9.7/util/ich_descriptors_tool'
installing
install flags: install SHELL=/nix/store/p0vd3ydvxplbpjffkpblwj5dahcmp9ri-bash-4.2-p45/bin/bash    
building compiler
Checking for a C compiler... found.
Target arch is x86
Target OS is Linux
building features
Checking for FTDI support... found.
Checking for FT232H support in libftdi... found.
Checking if Linux SPI headers are present... yes.
Checking for utsname support... found.
building install
mkdir -p /usr/local/sbin
mkdir: cannot create directory '/usr/local': Permission denied
make: *** [install] Error 1
builder for `/nix/store/bdibvz3z12iyw9gclwih7zz1svmlcsan-flashrom-0.9.7.drv' failed with exit code 2
error: build of `/nix/store/bdibvz3z12iyw9gclwih7zz1svmlcsan-flashrom-0.9.7.drv' failed
```
