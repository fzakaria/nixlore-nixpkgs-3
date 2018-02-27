From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.0.0
Date: Tue, 27 Feb 2018 06:31:17 +0000
Message-ID: <35813.c368762163@nixpkgs.nixlore.dev>
In-Reply-To: <35813@nixpkgs.nixlore.dev>
References: <35813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35813#issuecomment-368762163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35813&attempt_id=16a90b9d-289d-448e-af4e-90d150cb0737)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/var/lib/rc.d/init.d/virtlogd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/var/lib/rc.d/init.d/libvirtd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/var/lib/rc.d/init.d/libvirt-guests: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/var/lib/rc.d/init.d/virtlockd: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libvirt-4.0.0.drv-0 in /nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0...
moving /nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/sbin/* to /nix/store/640xi03pfzc488bg99b35xvicdqa60l5-libvirt-4.0.0/bin
```
