From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libvirt: 4.5.0 -> 4.6.0" and attempted fixes
Date: Tue, 21 Aug 2018 21:49:56 +0000
Message-ID: <45440.c414833333@nixpkgs.nixlore.dev>
In-Reply-To: <45440@nixpkgs.nixlore.dev>
References: <45440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45440#issuecomment-414833333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45440&attempt_id=47551fa9-b4dd-4d8e-a13e-ec8eff082ca5)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0...
moving /nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/sbin/* to /nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0/bin
/nix/store/3nhafh72ai3irhbm4h7hq8wwdp64ji0r-libvirt-4.5.0
```
