From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] edk2.mkDerivation: fix structuredAttrs, OVMF*: fix structuredAttrs, remove redundant attributes
Date: Mon, 28 Dec 2026 04:06:37 +0000
Message-ID: <608323.c8138662046@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323#issuecomment-8138662046
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608323 --additional-package OVMF.tests`
Commit: `86c00e4ece3a0b4381344e49aee6679e81845e62`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- OVMF-cloud-hypervisor

  ✅ 2 tests built:

- OVMF.tests.secureBoot-systemd-boot
- OVMF.tests.basic-systemd-boot

  ✅ 43 packages built:

- edk2-uefi-shell
- OVMF-amdsev
- OVMF
- OVMF-inteltdx
- OVMF-xen
- OVMFFull
- goldboot
- kraft
- libvirt
- libvirt-glib
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- libvirt-dbus
- libvmi
- minikube
- podman-bootc
- mgmt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- xen (python314Packages.xen)
- collectd
- prometheus-libvirt-exporter
- libguestfs (python314Packages.guestfs)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- python314Packages.libvirt-python
- rubyPackages_4_0.ruby-libvirt
- appvm
- gnome-boxes
- virt-manager
- virt-viewer
- quickemu
- virt-top
- xen-guest-agent
- python315Packages.xen
- python315Packages.libvirt-python
- python315Packages.guestfs
- virt-v2v
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- virtnbdbackup
- librenms
- field-monitor
- vagrant
- quickgui
- diffoscope

---

OVMF-cloud-hypervisor
<pre>     to /build/edk2-202611-unvendored-src/Conf/build_rule.txt
Copying $EDK_TOOLS_PATH/Conf/tools_def.template
     to /build/edk2-202611-unvendored-src/Conf/tools_def.txt
Copying $EDK_TOOLS_PATH/Conf/target.template
     to /build/edk2-202611-unvendored-src/Conf/target.txt
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Build environment: Linux-6.18.68-x86_64-with-glibc2.44
Build start time: 00:00:00, Jan.01 1980

build.py...
 : error 3000: The macro name must be in the pattern [A-Z][A-Z0-9_]*
	 NETWORK_IP6_ENABLE

- Failed -
Build end time: 03:32:41, Dec.28 2026
Build total time: 00:00:00
</pre>
