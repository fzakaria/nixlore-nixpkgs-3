From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Sat, 14 Mar 2020 21:02:50 +0000
Message-ID: <82603.r374753902@nixpkgs.nixlore.dev>
In-Reply-To: <82603@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#pullrequestreview-374753902
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! Works fine locally for me (tested with `qemu-vm.nix` and separately with a system with bootloader that supports initrd secrets).

Note reverse-incompatible `boot.initrd.network.host{RSA,DSS,ECDSA}Key` option removal.

Should be good to merge once test passes.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
