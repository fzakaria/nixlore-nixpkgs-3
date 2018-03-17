From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Sat, 17 Mar 2018 05:09:42 +0000
Message-ID: <37214.c373895112@nixpkgs.nixlore.dev>
In-Reply-To: <37214@nixpkgs.nixlore.dev>
References: <37214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37214#issuecomment-373895112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37214&attempt_id=463645a2-20c0-4c75-b1e5-f16d9133b9e5)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-libvirt-4.1.0.drv-0 in /nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0...
moving /nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/sbin/* to /nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0/bin
/nix/store/nwhs9pmzimn9n4qkfkdy8x51hqrxhlg4-libvirt-4.1.0
```
