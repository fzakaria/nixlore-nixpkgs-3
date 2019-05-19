From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice updates
Date: Sun, 19 May 2019 05:05:38 +0000
Message-ID: <60787.c493727434@nixpkgs.nixlore.dev>
In-Reply-To: <60787@nixpkgs.nixlore.dev>
References: <60787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60787#issuecomment-493727434
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  34 package were build:
- aqemu (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - cloud-init (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - cloud-utils (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - gnome3.gnome-boxes (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - kvm (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - libguestfs (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - libguestfs-with-appliance (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - libvirt-glib (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - libvmi (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - looking-glass-client (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - memtest86-efi (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - minikube (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - python27Packages.guestfs (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - python37Packages.guestfs (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu_test (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu_xen (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu_xen-light (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu_xen_4_10 (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - qemu_xen_4_10-light (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - remmina (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - spice (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - spice-gtk (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - spice-protocol (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - spice-vdagent (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - vagrant (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - virtviewer (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - virtmanager (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - virtmanager-qt (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - xen (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - xen-slim (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - xenPackages.xen_4_10-slim (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - xenPackages.xen_4_10-vanilla (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
  - xorg.xf86videoqxl (qemu_kvm ,qemu_xen_4_8 ,qemu_xen_4_8-light ,spice_gtk ,spice_protocol ,virt-viewer)
