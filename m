From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vboot: disable host autodetection
Date: Tue, 27 Feb 2018 13:22:58 +0000
Message-ID: <35846.c368871336@nixpkgs.nixlore.dev>
In-Reply-To: <35846@nixpkgs.nixlore.dev>
References: <35846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35846#issuecomment-368871336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35846&attempt_id=894e7f3b-58cd-47b3-9f8b-ada8b525bcd2)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/lib  /nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin 
patching script interpreter paths in /nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/dev_debug_vboot: interpreter directive changed from "/bin/sh -ue" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -ue"
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/tpm-nvsize: interpreter directive changed from " /bin/sh -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -e"
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/vbutil_what_keys: interpreter directive changed from "/bin/sh -u" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -u"
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/enable_dev_usb_boot: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/chromeos-tpm-recovery: interpreter directive changed from "/bin/sh -u" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -u"
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023/bin/dev_make_keypair: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
checking for references to /tmp/nix-build-vboot_reference-20171023.drv-0 in /nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023...
/nix/store/rivkbvq2hz569bqvkp1n3qi0byda2fzh-vboot_reference-20171023
```
