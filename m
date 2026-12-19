From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 23:24:31 +0000
Message-ID: <604708.c7876620664@nixpkgs.nixlore.dev>
In-Reply-To: <604708@nixpkgs.nixlore.dev>
References: <604708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604708#issuecomment-7876620664
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604708`
Commit: `9d28e26c9a687c9c333bb809125a51d5a257e474`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.broadcom_sta
- linuxPackages_zen.broadcom_sta

  ❌ 8 packages failed to build:

- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)

  ✅ 109 packages built:

- linux_zen (linuxPackages_zen.kernel)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxPackages_zen.ch9344 (linuxKernel.packages.linux_zen.ch9344)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.dddvb (linuxKernel.packages.linux_zen.dddvb)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)
- linuxPackages_zen.ajantv2 (linuxKernel.packages.linux_zen.ajantv2)
- linuxPackages_zen.ebpf-headers (linuxKernel.packages.linux_zen.ebpf-headers)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.efa (linuxKernel.packages.linux_zen.efa)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
- linuxPackages_zen.ethercat (linuxKernel.packages.linux_zen.ethercat)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_zen.fanout (linuxKernel.packages.linux_zen.fanout)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)
- linuxPackages_zen.gcadapter-oc-kmod (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.gpu-unlock (linuxKernel.packages.linux_zen.gpu-unlock)
- linuxPackages_zen.hailo1x (linuxKernel.packages.linux_zen.hailo1x)
- linuxPackages_zen.hailo8 (linuxKernel.packages.linux_zen.hailo8)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.hid-ite8291r3 (linuxKernel.packages.linux_zen.hid-ite8291r3)
- linuxPackages_zen.hid-t150 (linuxKernel.packages.linux_zen.hid-t150)
- linuxPackages_zen.hid-tmff2 (linuxKernel.packages.linux_zen.hid-tmff2)
- linuxPackages_zen.hpuefi-mod (linuxKernel.packages.linux_zen.hpuefi-mod)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.iio-utils (linuxKernel.packages.linux_zen.iio-utils)
- linuxPackages_zen.ipu6-drivers (linuxKernel.packages.linux_zen.ipu6-drivers)
- linuxPackages_zen.ipu7-drivers (linuxKernel.packages.linux_zen.ipu7-drivers)
- linuxPackages_zen.it87 (linuxKernel.packages.linux_zen.it87)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)
- linuxPackages_zen.linux-gpib (linuxKernel.packages.linux_zen.linux-gpib)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_zen.mdio-netlink (linuxKernel.packages.linux_zen.mdio-netlink)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.mstflint_access (linuxKernel.packages.linux_zen.mstflint_access)
- linuxPackages_zen.nct6687d (linuxKernel.packages.linux_zen.nct6687d)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
- linuxPackages_zen.new-lg4ff (linuxKernel.packages.linux_zen.new-lg4ff)
- linuxPackages_zen.mwprocapture (linuxKernel.packages.linux_zen.mwprocapture)
- linuxPackages_zen.nullfsvfs (linuxKernel.packages.linux_zen.nullfsvfs)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nxp-pn5xx (linuxKernel.packages.linux_zen.nxp-pn5xx)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.bbswitch (linuxKernel.packages.linux_zen.bbswitch)
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.r8125 (linuxKernel.packages.linux_zen.r8125)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
- linuxPackages_zen.r8168 (linuxKernel.packages.linux_zen.r8168)
- linuxPackages_zen.rr-zen_workaround (linuxKernel.packages.linux_zen.rr-zen_workaround)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_zen.rtl8852bu (linuxKernel.packages.linux_zen.rtl8852bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)
- linuxPackages_zen.rust-out-of-tree-module (linuxKernel.packages.linux_zen.rust-out-of-tree-module)
- linuxPackages_zen.ryzen-smu (linuxKernel.packages.linux_zen.ryzen-smu)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- linuxPackages_zen.sheep-net (linuxKernel.packages.linux_zen.sheep-net)
- linuxPackages_zen.system76 (linuxKernel.packages.linux_zen.system76)
- linuxPackages_zen.system76-io (linuxKernel.packages.linux_zen.system76-io)
- linuxPackages_zen.systemtap (linuxKernel.packages.linux_zen.systemtap)
- linuxPackages_zen.msi-ec (linuxKernel.packages.linux_zen.msi-ec)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.trelay (linuxKernel.packages.linux_zen.trelay)
- linuxPackages_zen.tt-kmd (linuxKernel.packages.linux_zen.tt-kmd)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)
- linuxPackages_zen.universal-pidff (linuxKernel.packages.linux_zen.universal-pidff)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v86d (linuxKernel.packages.linux_zen.v86d)
- linuxPackages_zen.veikk-linux-driver (linuxKernel.packages.linux_zen.veikk-linux-driver)
- linuxPackages_zen.vendor-reset (linuxKernel.packages.linux_zen.vendor-reset)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.virtio_vmmci (linuxKernel.packages.linux_zen.virtio_vmmci)
- linuxPackages_zen.asus-ec-sensors (linuxKernel.packages.linux_zen.asus-ec-sensors)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.turbostat (linuxKernel.packages.linux_zen.turbostat)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.yt6801 (linuxKernel.packages.linux_zen.yt6801)
- linuxPackages_zen.xpad-noone (linuxKernel.packages.linux_zen.xpad-noone)
- linuxPackages_zen.zenergy (linuxKernel.packages.linux_zen.zenergy)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)
- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.aws-neuronx (linuxKernel.packages.linux_zen.aws-neuronx)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.zfs_2_4 (linuxPackages_zen.zfs_unstable)
- linuxPackages_zen.systemd (linuxKernel.packages.linux_zen.systemd)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)

---

Error logs: `x86_64-linux`

linuxPackages_zen.chipsec
<pre>  File &quot;/nix/store/0ayv98j1ydkkadrf2adnmsnqqj6c8c08-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0ayv98j1ydkkadrf2adnmsnqqj6c8c08-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 131, in run
  File &quot;&lt;string&gt;&quot;, line 88, in _build_linux_driver
  File &quot;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 473, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File &quot;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-C&#x27;, &#x27;/build/source/build/lib.linux-x86_64-cpython-314/drivers/linux&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

linuxPackages_zen.lkrg
<pre>src/modules/exploit_detection/p_exploit_detection.c: In function &#x27;p_update_ed_process&#x27;:
src/modules/exploit_detection/p_exploit_detection.c:452:4: error: implicit declaration of function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:19:1: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
   18 | #include &quot;../../p_lkrg_main.h&quot;
  +++ |+#include &lt;string.h&gt;
   19 |
src/modules/exploit_detection/p_exploit_detection.c:452:4: warning: incompatible implicit declaration of built-in function &#x27;strncpy&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wbuiltin-declaration-mismatch-Wbuiltin-declaration-mismatch8;;]
  452 |    strncpy(p_source-&gt;p_ed_task.p_comm, p_task-&gt;comm, TASK_COMM_LEN);
      |    ^~~~~~~
src/modules/exploit_detection/p_exploit_detection.c:452:4: note: include &#x27;&lt;string.h&gt;&#x27; or provide a declaration of &#x27;strncpy&#x27;
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: src/modules/exploit_detection/p_exploit_detection.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:109: all] Error 2</pre>

linuxPackages_zen.nvidia_x11_beta_open
<pre> 1730 | #include &lt;linux/of_gpio.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: nvidia/nv-ipc-soc.o] Error 1
make[5]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: nvidia/nv-pat.o] Error 1
In file included from ././common/inc/nv-dmabuf.h:27,
                 from nvidia/nv-dmabuf.c:24:
././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
 1730 | #include &lt;linux/of_gpio.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: nvidia/nv-dmabuf.o] Error 1
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxPackages_zen.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/fortify-string.h:593:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  593 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_zen.system76-acpi
<pre>      |                ^
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:564:16: warning: excess elements in struct initializer
system76_acpi.c:564:16: note: (near initialization for &#x27;system76_driver&#x27;)
system76_acpi.c:570:1: warning: data definition has no type or storage class
  570 | module_acpi_driver(system76_driver);
      | ^~~~~~~~~~~~~~~~~~
system76_acpi.c:570:1: error: type defaults to &#x27;int&#x27; in declaration of &#x27;module_acpi_driver&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
system76_acpi.c:570:1: error: parameter names (without types) in function declaration [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeclaration-missing-parameter-type-Wdeclaration-missing-parameter-type8;;]
system76_acpi.c:560:27: error: storage size of &#x27;system76_driver&#x27; isn&#x27;t known
  560 | static struct acpi_driver system76_driver = {
      |                           ^~~~~~~~~~~~~~~
system76_acpi.c:560:27: warning: &#x27;system76_driver&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: system76_acpi.o] Error 1
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:5: all] Error 2</pre>

linuxPackages_zen.tsme-test
<pre>/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/printk.h:483:33: note: in definition of macro &#x27;printk_index_wrap&#x27;
  483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
      |                                 ^~~~~~~~~~~
/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/include/linux/printk.h:574:9: note: in expansion of macro &#x27;printk&#x27;
  574 |         printk(KERN_NOTICE pr_fmt(fmt), ##__VA_ARGS__)
      |         ^~~~~~
tsme-test.c:103:17: note: in expansion of macro &#x27;pr_notice&#x27;
  103 |                 pr_notice(&quot;SME status: cpuid_ebx(0x8000001f)=%#010x\n&quot;, cpuid_ebx(0x8000001f));
      |                 ^~~~~~~~~
tsme-test.c:119:9: error: implicit declaration of function &#x27;rdmsrl&#x27;; did you mean &#x27;rdmsr&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         rdmsrl(0xc0010010, msr);
      |         ^~~~~~
      |         rdmsr
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: tsme-test.o] Error 1
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_zen.vmm_clock
<pre>   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
vmm_clock_main.c: In function &#x27;vmm_register_clock&#x27;:
vmm_clock_main.c:160:9: error: implicit declaration of function &#x27;wrmsrl&#x27;; did you mean &#x27;wrmsrq&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  160 |         wrmsrl(msr_vmm_system_time, pa);
      |         ^~~~~~
      |         wrmsrq
make[4]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/scripts/Makefile.build:290: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/kzhb4lchx4ylbrzcr3xf9vpv4vsf7wjm-linux-zen-7.3.10-dev/lib/modules/7.3.10-zen1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>

linuxPackages_zen.ecapture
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
