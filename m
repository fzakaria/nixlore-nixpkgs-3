From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.0.0
Date: Tue, 27 Feb 2018 06:23:59 +0000
Message-ID: <35813.c368760911@nixpkgs.nixlore.dev>
In-Reply-To: <35813@nixpkgs.nixlore.dev>
References: <35813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35813#issuecomment-368760911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35813&attempt_id=4b0a8a1f-26db-4cf9-a9be-3f0703ce6b1c)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0...
moving /nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/sbin/* to /nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0/bin
/nix/store/77qmrp9yn2niair1f0qfl6qxpj48a63d-libvirt-4.0.0
```
