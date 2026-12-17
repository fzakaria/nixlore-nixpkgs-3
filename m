From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] openvswitch: 3.7.1 -> 3.7.2
Date: Thu, 17 Dec 2026 03:51:49 +0000
Message-ID: <603482.c7794434580@nixpkgs.nixlore.dev>
In-Reply-To: <603482@nixpkgs.nixlore.dev>
References: <603482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603482#issuecomment-7794434580
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603482 --additional-package openvswitch.tests`
Commit: `cbb54c26f6cbfed870855b478ecfa1ceec18b8db`

---
### `x86_64-linux`

  ❌ 40 packages failed to build:

- appvm
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- openvswitch
- minikube
- kraft
- libvirt-glib
- perlPackages.SysVirt (perl5Packages.SysVirt)
- mgmt
- prometheus-libvirt-exporter
- podman-bootc
- python313Packages.libvirt
- pipework
- xen (python313Packages.xen)
- libvmi
- python314Packages.libvirt
- python314Packages.xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- ovn
- libvirt-dbus
- libvirt
- virt-top
- collectd
- rubyPackages_4_0.ruby-libvirt
- virt-viewer
- xen-guest-agent
- librenms
- virtnbdbackup
- libguestfs (python313Packages.guestfs)
- qemu_xen
- virt-manager
- python314Packages.guestfs
- vagrant
- gnome-boxes
- field-monitor
- fdroidserver
- virt-v2v
- diffoscope
- openvswitch.tests.incus
- openvswitch.tests.default

  ✅ 1 package built:

- openvswitch-dpdk

---

openvswitch
<pre>a633fa1f-1902-4080-afda-b5bd93f3bdae zero  2
==== Contents of tests/testsuite.dir/2117/output ====
[{&quot;uuid&quot;:[&quot;uuid&quot;,&quot;a633fa1f-1902-4080-afda-b5bd93f3bdae&quot;]}]
[{&quot;uuid&quot;:[&quot;uuid&quot;,&quot;61140ca8-1277-49da-9197-7bb20d36bb86&quot;]}]
[{&quot;count&quot;:1}]
[{&quot;uuid&quot;:[&quot;uuid&quot;,&quot;f6ed7133-55e9-4655-b0c9-2db910454d9e&quot;]}]
[{&quot;uuid&quot;:[&quot;uuid&quot;,&quot;27b80b63-4bdf-4d63-835c-35f090408e0a&quot;]}]
[{&quot;rows&quot;:[]}]
[{&quot;rows&quot;:[{&quot;_uuid&quot;:[&quot;uuid&quot;,&quot;27b80b63-4bdf-4d63-835c-35f090408e0a&quot;],&quot;_version&quot;:[&quot;uuid&quot;,&quot;dc9016a8-70fc-4dc1-9f6a-1b08066a00f3&quot;],&quot;name&quot;:&quot;three&quot;,&quot;number&quot;:3}]}]
[{&quot;rows&quot;:[{&quot;_uuid&quot;:[&quot;uuid&quot;,&quot;f6ed7133-55e9-4655-b0c9-2db910454d9e&quot;],&quot;_version&quot;:[&quot;uuid&quot;,&quot;1176be27-e56c-4fca-a054-1ed6f4dd006b&quot;],&quot;name&quot;:&quot;two&quot;,&quot;number&quot;:2}]}]
[{&quot;count&quot;:1},{&quot;rows&quot;:[]}]
[{&quot;count&quot;:1},{&quot;rows&quot;:[]},{&quot;rows&quot;:[{&quot;_uuid&quot;:[&quot;uuid&quot;,&quot;a633fa1f-1902-4080-afda-b5bd93f3bdae&quot;],&quot;_version&quot;:[&quot;uuid&quot;,&quot;87d57594-ff6b-452f-a5fc-060d841af4aa&quot;],&quot;name&quot;:&quot;zero&quot;,&quot;number&quot;:2}]}]
==== Contents of tests/testsuite.dir/2117/run ====
#! /bin/sh
cd &#x27;/build/source/tests&#x27;
case $# in
  0) exec ${CONFIG_SHELL-/nix/store/8favl12dxjfxwzgqq5jh53k2kjn19nn9-bash-5.3p9/bin/bash} &quot;/build/source/./tests/testsuite&quot; -v -d  AUTOTEST_PATH=&#x27;utilities:vswitchd:ovsdb:vtep:tests:ipsec::&#x27; 2117 ;;
  *) exec ${CONFIG_SHELL-/nix/store/8favl12dxjfxwzgqq5jh53k2kjn19nn9-bash-5.3p9/bin/bash} &quot;/build/source/./tests/testsuite&quot; -v -d  AUTOTEST_PATH=&#x27;utilities:vswitchd:ovsdb:vtep:tests:ipsec::&#x27; 2117 &quot;$@&quot; ;;
esac
exit 1</pre>
