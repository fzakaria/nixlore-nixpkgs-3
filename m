From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mwprocapture: install module through modules_install
Date: Sun, 20 Dec 2026 03:25:14 +0000
Message-ID: <604922.c7879701996@nixpkgs.nixlore.dev>
In-Reply-To: <604922@nixpkgs.nixlore.dev>
References: <604922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604922#issuecomment-7879701996
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604922`
Commit: `0644dd2751dc594690710139e0b395403d949bda`

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- linuxKernel.packages.linux_6_1.mwprocapture
- linuxKernel.packages.linux_6_6.mwprocapture
- linuxPackages.mwprocapture (linuxKernel.packages.linux_6_18.mwprocapture)
- linuxPackages_latest.mwprocapture (linuxKernel.packages.linux_7_3.mwprocapture)
- linuxKernel.packages.linux_6_12.mwprocapture

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_1.mwprocapture
<pre>  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/dma/mw-dma-kernel.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/dma/mw-dma-phy.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/ospi-linux.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/linux-file.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2-sg-buf.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-dev.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-ioctl.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/alsa.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/capture.o
  LD [M]  /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: error adding symbols: file in wrong format
make[2]: *** [/nix/store/8c2c92pq1hk8kmrbcdisnxcraz2n0s6s-linux-6.1.196-dev/lib/modules/6.1.196/source/scripts/Makefile.build:463: /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o] Error 1
make[1]: *** [/nix/store/8c2c92pq1hk8kmrbcdisnxcraz2n0s6s-linux-6.1.196-dev/lib/modules/6.1.196/source/Makefile:2040: /build/ProCaptureForLinux_1.3.4458/src] Error 2
make[1]: Leaving directory &#x27;/nix/store/8c2c92pq1hk8kmrbcdisnxcraz2n0s6s-linux-6.1.196-dev/lib/modules/6.1.196/build&#x27;
make: *** [Makefile:36: all] Error 2</pre>

linuxKernel.packages.linux_6_6.mwprocapture
<pre>  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/dma/mw-dma-phy.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/ospi-linux.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/linux-file.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2-sg-buf.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-dev.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-ioctl.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/alsa.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/capture.o
  LD [M]  /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: error adding symbols: file in wrong format
make[3]: *** [/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/source/scripts/Makefile.build:438: /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o] Error 1
make[2]: *** [/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:1948: /build/ProCaptureForLinux_1.3.4458/src] Error 2
make[1]: *** [/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/1pk0fcxrwc2qzq6h94lh3ys66anpjsda-linux-6.6.166-dev/lib/modules/6.6.166/build&#x27;
make: *** [Makefile:36: all] Error 2</pre>

linuxPackages.mwprocapture
<pre>  CC [M]  sources/ospi/linux-file.o
  CC [M]  sources/avstream/v4l2.o
  CC [M]  sources/avstream/v4l2-sg-buf.o
  CC [M]  sources/avstream/mw-event-dev.o
  CC [M]  sources/avstream/mw-event-ioctl.o
  CC [M]  sources/avstream/alsa.o
  CC [M]  sources/avstream/capture.o
  LD [M]  ProCapture.o
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: error adding symbols: file in wrong format
make[4]: *** [/nix/store/8z1cyf222zhx4kdcqdwxbhka5fp10w9p-linux-6.18.69-dev/lib/modules/6.18.69/source/scripts/Makefile.build:503: ProCapture.o] Error 1
make[3]: *** [/nix/store/8z1cyf222zhx4kdcqdwxbhka5fp10w9p-linux-6.18.69-dev/lib/modules/6.18.69/source/Makefile:2051: .] Error 2
make[2]: *** [/nix/store/8z1cyf222zhx4kdcqdwxbhka5fp10w9p-linux-6.18.69-dev/lib/modules/6.18.69/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/ProCaptureForLinux_1.3.4458/src&#x27;
make[1]: *** [/nix/store/8z1cyf222zhx4kdcqdwxbhka5fp10w9p-linux-6.18.69-dev/lib/modules/6.18.69/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8z1cyf222zhx4kdcqdwxbhka5fp10w9p-linux-6.18.69-dev/lib/modules/6.18.69/build&#x27;
make: *** [Makefile:36: all] Error 2</pre>

linuxPackages_latest.mwprocapture
<pre>  CC [M]  sources/ospi/linux-file.o
  CC [M]  sources/avstream/v4l2.o
  CC [M]  sources/avstream/v4l2-sg-buf.o
  CC [M]  sources/avstream/mw-event-dev.o
  CC [M]  sources/avstream/mw-event-ioctl.o
  CC [M]  sources/avstream/alsa.o
  CC [M]  sources/avstream/capture.o
  LD [M]  ProCapture.o
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: ./ProCaptureLib.o: error adding symbols: file in wrong format
make[4]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/scripts/Makefile.build:510: ProCapture.o] Error 1
make[3]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/ProCaptureForLinux_1.3.4458/src&#x27;
make[1]: *** [/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/2d1fixsg22j818vbv57cb3sdx6cj1k13-linux-7.3.10-dev/lib/modules/7.3.10/build&#x27;
make: *** [Makefile:36: all] Error 2</pre>

linuxKernel.packages.linux_6_12.mwprocapture
<pre>  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/dma/mw-dma-phy.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/ospi-linux.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/ospi/linux-file.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/v4l2-sg-buf.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-dev.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/mw-event-ioctl.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/alsa.o
  CC [M]  /build/ProCaptureForLinux_1.3.4458/src/sources/avstream/capture.o
  LD [M]  /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: /build/ProCaptureForLinux_1.3.4458/src/ProCaptureLib.o: error adding symbols: file in wrong format
make[3]: *** [/nix/store/wlgb97dk140a5zci6zgfipik50ccvibw-linux-6.12.123-dev/lib/modules/6.12.123/source/scripts/Makefile.build:425: /build/ProCaptureForLinux_1.3.4458/src/ProCapture.o] Error 1
make[2]: *** [/nix/store/wlgb97dk140a5zci6zgfipik50ccvibw-linux-6.12.123-dev/lib/modules/6.12.123/source/Makefile:1983: /build/ProCaptureForLinux_1.3.4458/src] Error 2
make[1]: *** [/nix/store/wlgb97dk140a5zci6zgfipik50ccvibw-linux-6.12.123-dev/lib/modules/6.12.123/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/wlgb97dk140a5zci6zgfipik50ccvibw-linux-6.12.123-dev/lib/modules/6.12.123/build&#x27;
make: *** [Makefile:36: all] Error 2</pre>
