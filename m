From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-cxx: enable structuredAttrs, add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 24 Dec 2026 11:01:18 +0000
Message-ID: <597970.c8030619590@nixpkgs.nixlore.dev>
In-Reply-To: <597970@nixpkgs.nixlore.dev>
References: <597970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597970#issuecomment-8030619590
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597970`
Commit: `06fe6cf1a7bd154bd94f88c9935961f7b8060a55`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nanomq

  ❌ 34 packages failed to build:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxKernel.packages.linux_7_3.ecapture
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- koboldcpp-rocm
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- linuxPackages_latest.ecapture
- llama-cpp-rocm
- ollama-rocm
- magma (magma-hip)
- python314Packages.amd-aiter
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- python313Packages.amd-aiter
- stable-diffusion-cpp-rocm
- opensplatWithRocm
- zluda
- voxtype-hip
- python314Packages.torchWithRocm
- python313Packages.torchWithRocm

  ✅ 62 packages built:

- automysqlbackup
- foundationdb
- avogadrolibs
- avogadro2
- amarok
- jami
- kdePackages.akonadi-mime
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaddressbook
- kdePackages.akonadi
- kdePackages.akonadi-contacts
- kdePackages.kdepim-addons
- kdePackages.kgpg
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kdepim-runtime
- kdePackages.kmail-account-wizard
- kdePackages.korganizer
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.akonadi-import-wizard
- kdePackages.messagelib
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.merkuro
- kdePackages.pimcommon
- kdePackages.zanshin
- kdePackages.kontact
- kdePackages.akonadi-search
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kmymoney
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb_1011
- mmtf-cpp
- msgpack-cxx
- mariadb_118
- mvoice
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- ocsp-server
- opendht
- pam_mysql
- pymol
- python313Packages.foundationdb
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- python314Packages.foundationdb
- novalist
- sogo
- sope
- zoneminder
- kdePackages.kalarm
- toppra
- snipe-it

---

ecapture
<pre>/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0x61f): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0x62d): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0x63b): undefined reference to `ibv_close_device&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0x856): undefined reference to `ibv_reg_mr&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0x904): undefined reference to `ibv_query_port&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: /nix/store/fznzfhh5jpsblzixqxczxixcq902xi97-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_cleanup&#x27;:
(.text+0xa93): undefined reference to `ibv_dereg_mr&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xaae): undefined reference to `ibv_destroy_qp&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xab7): undefined reference to `ibv_destroy_cq&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xac0): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xac9): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xad2): undefined reference to `ibv_close_device&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: /nix/store/fznzfhh5jpsblzixqxczxixcq902xi97-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_create&#x27;:
(.text+0xb55): undefined reference to `ibv_get_device_list&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xc73): undefined reference to `ibv_free_device_list&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xcc1): undefined reference to `ibv_free_device_list&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: /nix/store/fznzfhh5jpsblzixqxczxixcq902xi97-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_findalldevs&#x27;:
(.text+0xd0c): undefined reference to `ibv_get_device_list&#x27;
/nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: (.text+0xd63): undefined reference to `ibv_free_device_list&#x27;
collect2: error: ld returned 1 exit status</pre>

rocmPackages.hipblaslt
<pre>Job completed: /build/client-gfx1201-854ab0.o
Job completed: /build/client-gfx908-60106d.o
Job completed: /build/client-gfx90a-dc11cd.o
Job completed: /build/client-gfx942-826030.o
Job completed: /build/client-gfx950-ff2df2.o
Job completed: clients/CMakeFiles/hipblaslt-bench.dir/bench/src/client.cpp.o
[238/249] Building CXX object tensilelite/CMakeFiles/tensilelite-host.dir/src/msgpack/MessagePack.cpp.o
Job completed: /build/MessagePack-gfx1100-eb8da2.o
Job completed: /build/MessagePack-gfx1101-e96040.o
Job completed: /build/MessagePack-gfx1150-4a8daa.o
Job completed: /build/MessagePack-gfx1151-366f31.o
Job completed: /build/MessagePack-gfx1200-6fbc93.o
Job completed: /build/MessagePack-gfx1201-b4464d.o
Job completed: /build/MessagePack-gfx908-ff52d8.o
Job completed: /build/MessagePack-gfx90a-ae63e5.o
Job completed: /build/MessagePack-gfx942-24b95d.o
Job completed: /build/MessagePack-gfx950-74128c.o
Job completed: tensilelite/CMakeFiles/tensilelite-host.dir/src/msgpack/MessagePack.cpp.o
[248/249] Linking CXX executable clients/hipblaslt-api-overhead
ninja: build stopped: interrupted by user.</pre>
