From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix build against 5.6
Date: Tue, 07 Apr 2020 14:20:28 +0000
Message-ID: <84595.c610415226@nixpkgs.nixlore.dev>
In-Reply-To: <84595@nixpkgs.nixlore.dev>
References: <84595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84595#issuecomment-610415226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 84595` [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:
- bareos

- linuxPackages_hardkernel_4_14.zfs

- linuxPackages_hardkernel_4_14.zfsStable

- linuxPackages_hardkernel_4_14.zfsUnstable

- linuxPackages_hardkernel_latest.zfs

- linuxPackages_hardkernel_latest.zfsStable

- linuxPackages_hardkernel_latest.zfsUnstable

  1 package blacklisted:
- tests.nixos-functions.nixosTest-test

  16 packages failed to build:
- ceph (ceph-dev)

- ceph-client

- deepin.dde-control-center

- deepin.dde-daemon

- deepin.dde-dock

- deepin.dde-file-manager

- deepin.dde-kwin

- deepin.dde-launcher

- deepin.dde-session-ui

- deepin.deepin-desktop-base

- deepin.deepin-desktop-schemas

- deepin.deepin-wallpapers

- deepin.startdde

- libceph

- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)

- sambaFull (samba4Full)

  65 packages built:
- collectd

- collectd-data

- deepin.dde-api

- docker-machine-kvm

- docker-machine-kvm2

- easysnap

- gnome3.gnome-boxes

- grub2 (grub2_full)

- grub2_efi

- grub2_pvgrub_image

- grub2_xen

- haskellPackages.libvirt-hs

- haskellPackages.libzfs

- libguestfs

- libguestfs-with-appliance

- libvirt

- libvirt-glib

- libvirt_5_9_0

- libvmi

- linuxPackages-libre.zfs (linuxPackages-libre.zfsStable ,linuxPackages-libre.zfsUnstable)

- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)

- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)

- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)

- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable ,linuxPackages_4_4.zfsUnstable)

- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)

- linuxPackages_5_5.zfs (linuxPackages_5_5.zfsStable ,linuxPackages_5_5.zfsUnstable)

- linuxPackages_5_6.zfs (linuxPackages_5_6.zfsStable ,linuxPackages_5_6.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)

- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)

- linuxPackages_latest-libre.zfs (linuxPackages_latest-libre.zfsStable ,linuxPackages_latest-libre.zfsUnstable)

- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)

- linuxPackages_latest_xen_dom0.zfs (linuxPackages_latest_xen_dom0.zfsStable ,linuxPackages_latest_xen_dom0.zfsUnstable)

- linuxPackages_latest_xen_dom0_hardened.zfs (linuxPackages_latest_xen_dom0_hardened.zfsStable ,linuxPackages_latest_xen_dom0_hardened.zfsUnstable)

- linuxPackages_testing_hardened.zfs (linuxPackages_testing_hardened.zfsStable ,linuxPackages_testing_hardened.zfsUnstable)

- linuxPackages_xen_dom0.zfs (linuxPackages_xen_dom0.zfsStable ,linuxPackages_xen_dom0.zfsUnstable)

- linuxPackages_xen_dom0_hardened.zfs (linuxPackages_xen_dom0_hardened.zfsStable ,linuxPackages_xen_dom0_hardened.zfsUnstable)

- minikube

- minishift

- nixops

- nixopsUnstable

- nixops_1_6_1

- os-prober

- perl528Packages.SysVirt

- perl530Packages.SysVirt

- python27Packages.guestfs

- python27Packages.libvirt

- python37Packages.guestfs

- python37Packages.libvirt

- python38Packages.guestfs

- python38Packages.libvirt

- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)

- rubyPackages_2_5.ruby-libvirt

- rubyPackages_2_7.ruby-libvirt

- sanoid

- terraform-full

- terraform-providers.libvirt

- terraform_0_11-full

- terragrunt

- vagrant

- virt-manager

- virt-manager-qt

- virt-top

- virt-viewer

- virtlyst

- zfs (zfsStable ,zfsUnstable)

- zfstools
