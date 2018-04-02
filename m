From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Mon, 02 Apr 2018 02:41:50 +0000
Message-ID: <38308.c377840953@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-377840953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38308&attempt_id=c640d7d6-0880-4771-9623-8f80eff5a69e)

Attempted: wineUnstable

Partial log (click to expand)
```
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/winedbg: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/regsvr32: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/winefile: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/winemine: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/winecfg: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/winepath: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/msiexec: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
/nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5/bin/wineconsole: interpreter directive changed from "/bin/sh" to "/nix/store/rw0zn08j64ckrmam47b3wbpn00cnya1z-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-wine-3.5.drv-0 in /nix/store/gxvy5mwx3qbfywznm07sihlixml7fqbz-wine-3.5...
cannot find section .dynamic
```
