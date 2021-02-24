From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 24 Feb 2021 08:18:41 +0000
Message-ID: <73095.c784895582@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-784895582
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are down to ~12~ 2.

- [x] nixos/modules/security/lock-kernel-modules.nix
- [ ] nixos/modules/tasks/filesystems/zfs.nix
- [x] nixos/modules/hardware/ksm.nix
- [x] nixos/modules/virtualisation/lxd.nix
- [x] nixos/modules/virtualisation/libvirtd.nix
- [ ] nixos/modules/virtualisation/openvswitch.nix
- [x] nixos/modules/virtualisation/anbox.nix
- [x] nixos/modules/services/x11/display-managers/gdm.nix
- [x] nixos/modules/services/hardware/brltty.nix
- [x] nixos/modules/services/hardware/tcsd.nix
- [x] nixos/modules/services/hardware/trezord.nix
- [x] nixos/modules/services/hardware/acpid.nix
