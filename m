From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Sat, 17 Mar 2018 05:14:56 +0000
Message-ID: <37214.c373895319@nixpkgs.nixlore.dev>
In-Reply-To: <37214@nixpkgs.nixlore.dev>
References: <37214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37214#issuecomment-373895319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37214&attempt_id=1c2d017e-0749-4991-b995-48c3ab51bec2)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0...
moving /nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/sbin/* to /nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0/bin
/nix/store/i6lvgsp5bza7q2xjf7pa5v4i3b42ixzl-libvirt-4.1.0
```
