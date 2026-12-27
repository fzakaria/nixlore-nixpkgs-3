From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] OVMF: backport TPM fixes
Date: Sun, 27 Dec 2026 18:22:29 +0000
Message-ID: <608119.c8127301908@nixpkgs.nixlore.dev>
In-Reply-To: <608119@nixpkgs.nixlore.dev>
References: <608119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608119#issuecomment-8127301908
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608119 --additional-package OVMF.tests`
Commit: `09c660fa4756f61ac81da5affc6ac69d7f8c2f54`

---
### `x86_64-linux`

  ✅ 2 tests built:

- OVMF.tests.basic-systemd-boot
- OVMF.tests.secureBoot-systemd-boot

  ✅ 40 packages built:

- OVMF
- OVMF-xen
- goldboot
- libvirt
- OVMFFull
- mgmt
- collectd
- libvmi
- field-monitor
- kraft
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- libvirt-glib
- prometheus-libvirt-exporter
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- libvirt-dbus
- minikube
- python313Packages.xen
- libguestfs (python314Packages.guestfs)
- python313Packages.guestfs
- rubyPackages_4_0.ruby-libvirt
- gnome-boxes
- diffoscope
- qemu_xen
- virt-top
- virt-viewer
- xen-guest-agent
- appvm
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- virt-manager
- virtnbdbackup
- vagrant
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- librenms
- virt-v2v
- quickemu
- quickgui
