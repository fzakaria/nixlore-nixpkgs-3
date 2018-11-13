From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: apply pruneLibtoolFiles
Date: Tue, 13 Nov 2018 06:11:46 +0000
Message-ID: <50296.c438149633@nixpkgs.nixlore.dev>
In-Reply-To: <50296@nixpkgs.nixlore.dev>
References: <50296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50296#issuecomment-438149633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50296&attempt_id=91f73c06-b763-4fcb-ad2a-5532ca5508ba)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0...
moving /nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/sbin/* to /nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0/bin
/nix/store/krd29zwnx8mp44khf070p3zk1csxxdl7-libvirt-4.7.0
```
