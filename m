From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 09:25:20 +0000
Message-ID: <45324.c414115167@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414115167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45324&attempt_id=d5e8ac94-631f-4289-b567-426203884909)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0...
moving /nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/sbin/* to /nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0/bin
/nix/store/37cfpicx7axzs3c1y7lsnz69dx8p85jv-libvirt-4.6.0
```
