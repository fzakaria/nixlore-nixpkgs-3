From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Mon, 29 Oct 2018 23:46:09 +0000
Message-ID: <47780.c434121361@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-434121361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=fb0bc398-852c-48cf-a9af-6b8c331366c2)

Attempted: systemd, networkmanager, libvirt, strongswan, docker

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0...
moving /nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/sbin/* to /nix/store/s6ssjbc4j9r09jf1rslwnra4025isabv-libvirt-4.7.0/bin
error: build of '/nix/store/ih9lcxmm1scidi2hvznfdhmslwiqsqnj-network-manager-1.12.2.drv' failed
```
