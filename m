From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Thu, 15 Mar 2018 03:00:08 +0000
Message-ID: <37053.c373245051@nixpkgs.nixlore.dev>
In-Reply-To: <37053@nixpkgs.nixlore.dev>
References: <37053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37053#issuecomment-373245051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37053&attempt_id=f4a96efe-5e49-4af4-baa7-d4693fb4cd5b)

Attempted: libvirt

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0...
moving /nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/sbin/* to /nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0/bin
/nix/store/cfdw4ihzjnj2j5i51i8ij9w572fy4wnb-libvirt-4.1.0
```
