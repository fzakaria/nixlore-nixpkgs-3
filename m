From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: apply pruneLibtoolFiles
Date: Tue, 13 Nov 2018 06:00:25 +0000
Message-ID: <50296.c438147521@nixpkgs.nixlore.dev>
In-Reply-To: <50296@nixpkgs.nixlore.dev>
References: <50296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50296#issuecomment-438147521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50296&attempt_id=9902268e-e4a5-4552-8dff-6bd382de28d0)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0...
moving /nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/sbin/* to /nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0/bin
/nix/store/47v7cvhqn25cm3w2ir0ra58i7kxndy5q-libvirt-4.7.0
```
