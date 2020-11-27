From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xen: build EFI binaries and drop unsupported versions
Date: Fri, 27 Nov 2020 22:48:15 +0000
Message-ID: <77421.c735005637@nixpkgs.nixlore.dev>
In-Reply-To: <77421@nixpkgs.nixlore.dev>
References: <77421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77421#issuecomment-735005637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 77421` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  14 packages built:

- gnome3.gnome-boxes
- libguestfs
- libguestfs-with-appliance
- libvmi
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- vagrant
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)
