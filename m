From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libvirt: 4.5.0 -> 4.6.0" and attempted fixes
Date: Tue, 21 Aug 2018 20:48:59 +0000
Message-ID: <45440.c414816927@nixpkgs.nixlore.dev>
In-Reply-To: <45440@nixpkgs.nixlore.dev>
References: <45440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45440#issuecomment-414816927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45440&attempt_id=b2335a43-4591-4672-a402-5075d66bb42c)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0...
moving /nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/sbin/* to /nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0/bin
/nix/store/rad9d4ip10a4q1wc0akp2nnbc6irpfy6-libvirt-4.5.0
```
