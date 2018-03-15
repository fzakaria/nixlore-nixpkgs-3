From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Thu, 15 Mar 2018 02:21:02 +0000
Message-ID: <37053.c373238630@nixpkgs.nixlore.dev>
In-Reply-To: <37053@nixpkgs.nixlore.dev>
References: <37053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37053#issuecomment-373238630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37053&attempt_id=78c0cc05-7f44-4975-b9a7-d560956a6841)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libvirt-4.1.0.drv-0 in /nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0...
moving /nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/sbin/* to /nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0/bin
/nix/store/jfbqbr66clkgzya6dsq42aiss6y5ic96-libvirt-4.1.0
```
