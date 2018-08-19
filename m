From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 14:07:09 +0000
Message-ID: <45324.c414130168@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414130168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45324&attempt_id=cd26560b-41e9-4433-ac6e-1db919af5b5f)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0...
moving /nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/sbin/* to /nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0/bin
/nix/store/24y5k8gynpdxi0rk5qrf4wrvf59l43zy-libvirt-4.6.0
```
