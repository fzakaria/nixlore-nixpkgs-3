From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 1.0.4 -> 1.0.6
Date: Thu, 08 Mar 2018 16:15:33 +0000
Message-ID: <36535.c371536687@nixpkgs.nixlore.dev>
In-Reply-To: <36535@nixpkgs.nixlore.dev>
References: <36535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36535#issuecomment-371536687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36535&attempt_id=c35f4460-da47-49e8-b327-cba4e716bb66)

Partial log (click to expand)
```
source root is source
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6/bin 
patching script interpreter paths in /nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6
/nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6/bin/gibo: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gibo-1.0.6.drv-0 in /nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6...
/nix/store/jk28x9x2szkp8cgfg3x7vmsrjhh4nabs-gibo-1.0.6
```
