From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 11.1.2 -> 11.2.0
Date: Sat, 02 Jan 2027 08:45:53 +0000
Message-ID: <610441.c8303028268@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441#issuecomment-8303028268
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610441`
Commit: `37c541999510e9cd7508703ed88d734af3995449`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)
- ocamlPackages.mirage-solo5 (ocamlPackages_latest.mirage-solo5)
- ocamlPackages.mirage-net-solo5 (ocamlPackages_latest.mirage-net-solo5)
- python314Packages.otcextensions
- solo5
- dnsvizor
- youtrack

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 82 packages built:

- cloud-utils
- alpine-make-vm-image
- cloud-init
- debos
- cot (python314Packages.cot)
- OVMFFull
- lima
- lima-full
- goldboot
- colima
- ironicclient (python314Packages.python-ironicclient)
- nemu
- glanceclient (python314Packages.python-glanceclient)
- barbicanclient (python314Packages.python-barbicanclient)
- kata-runtime
- manilaclient (python314Packages.python-manilaclient)
- mkosi-full
- neutronclient (python314Packages.python-neutronclient)
- heatclient (python314Packages.python-heatclient)
- openstackclient (python314Packages.python-openstackclient)
- open-watcom-bin-unwrapped
- magnumclient (python314Packages.python-magnumclient)
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- mistralclient (python314Packages.python-mistralclient)
- python314Packages.osc-lib
- python314Packages.os-client-config
- python314Packages.osc-placement
- python314Packages.oslo-db
- python314Packages.oslo-log
- python314Packages.oslo-concurrency
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- open-watcom-bin
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-keystoneclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- swiftclient (python314Packages.python-swiftclient)
- python314Packages.aodhclient
- python314Packages.python-zaqarclient
- python314Packages.oslo-metrics
- python314Packages.qemu
- python314Packages.tempest
- watcherclient (python314Packages.python-watcherclient)
- troveclient (python314Packages.python-troveclient)
- zunclient (python314Packages.python-zunclient)
- openstackclient-full
- out-of-tree
- qemu
- qemu-python-utils
- qemu-user
- qemu-utils
- python315Packages.qemu
- qemu_kvm
- qemu_test
- python315Packages.guestfs
- libguestfs (python314Packages.guestfs)
- qtemu
- seconlay
- quickemu
- qemu_xen
- gnome-boxes
- qemu_full
- tests.cross.mbuffer
- python315Packages.cot
- python315Packages.oslo-utils
- python315Packages.oslo-serialization
- vmctl
- python315Packages.oslo-log
- zpool-auto-expand-partitions
- virt-v2v
- vagrant
- prowler
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- quickgui
- tests.testers.lycheeLinkCheck.network
- diffoscope

---

python314Packages.otcextensions
<pre> - Worker 12 (74 tests) =&gt; 0:00:03.605039
 - Worker 13 (74 tests) =&gt; 0:00:03.838639
 - Worker 14 (74 tests) =&gt; 0:00:03.447041
 - Worker 15 (74 tests) =&gt; 0:00:03.780813
 - Worker 16 (74 tests) =&gt; 0:00:03.821317
 - Worker 17 (74 tests) =&gt; 0:00:03.326878
 - Worker 18 (74 tests) =&gt; 0:00:03.524033
 - Worker 19 (74 tests) =&gt; 0:00:02.856791
 - Worker 20 (74 tests) =&gt; 0:00:03.520378
 - Worker 21 (74 tests) =&gt; 0:00:03.047408
 - Worker 22 (74 tests) =&gt; 0:00:03.243610
 - Worker 23 (74 tests) =&gt; 0:00:03.221786
 - Worker 24 (74 tests) =&gt; 0:00:03.809580
 - Worker 25 (74 tests) =&gt; 0:00:03.806701
 - Worker 26 (74 tests) =&gt; 0:00:03.303598
 - Worker 27 (74 tests) =&gt; 0:00:04.092977
 - Worker 28 (74 tests) =&gt; 0:00:03.267024
 - Worker 29 (74 tests) =&gt; 0:00:03.806338
 - Worker 30 (74 tests) =&gt; 0:00:03.823219
 - Worker 31 (74 tests) =&gt; 0:00:04.034091</pre>

solo5
<pre>HOSTCC hvt/hvt_kvm.o
HOSTCC hvt/hvt_kvm_x86_64.o
HOSTCC hvt/hvt_seccomp_linux.o
HOSTCC hvt/hvt_module_blk.o
HOSTCC hvt/hvt_module_net.o
HOSTCC hvt/hvt_boot_info.debug.o
HOSTCC hvt/hvt_core.debug.o
HOSTCC hvt/hvt_main.debug.o
HOSTCC hvt/hvt_cpu_x86_64.debug.o
mv: cannot stat &#x27;hvt/hvt_boot_info.Td&#x27;: No such file or directory
make[1]: *** [GNUmakefile:54: hvt/hvt_boot_info.debug.o] Error 1
make[1]: *** Waiting for unfinished jobs....
mv: cannot stat &#x27;hvt/hvt_core.Td&#x27;: No such file or directory
make[1]: *** [GNUmakefile:54: hvt/hvt_core.debug.o] Error 1
HOSTLINK solo5-elftool
make[1]: Leaving directory &#x27;/build/solo5-v0.14.0/tenders&#x27;
make: *** [GNUmakefile:90: tenders] Error 2
make: *** Waiting for unfinished jobs....
make[1]: Leaving directory &#x27;/build/solo5-v0.14.0/elftool&#x27;
make[1]: Leaving directory &#x27;/build/solo5-v0.14.0/toolchain&#x27;</pre>
