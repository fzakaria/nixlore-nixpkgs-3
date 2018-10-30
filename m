From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Tue, 30 Oct 2018 01:19:13 +0000
Message-ID: <47780.c434137399@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-434137399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=9aee2045-480f-4c55-a918-532c606a7636)

Attempted: systemd, networkmanager, libvirt, strongswan, docker

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0...
moving /nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/sbin/* to /nix/store/c87x3ckfr4vwykf8778sn151iddmxyz9-libvirt-4.7.0/bin
error: build of '/nix/store/b10c0waa4zgf23ki9vnl088kxzjjq01y-network-manager-1.12.2.drv' failed
```
