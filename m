From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CGROUP_HUGETLB, CGROUP_PERF, CGROUP_RDMA
Date: Sun, 11 Nov 2018 08:38:45 +0000
Message-ID: <50225.c437652699@nixpkgs.nixlore.dev>
In-Reply-To: <50225@nixpkgs.nixlore.dev>
References: <50225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50225#issuecomment-437652699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50225&attempt_id=b2758277-fd83-476c-8ace-02990d3c7119)

Attempted: linux

Partial log (click to expand)
```
  CC [M]  drivers/usb/chipidea/ci_hdrc_zevio.o
  CC [M]  drivers/staging/vboxvideo/vbox_mode.o
  CC [M]  drivers/usb/chipidea/ci_hdrc_pci.o
  CC [M]  drivers/staging/vboxvideo/vbox_prime.o
  CC      drivers/tty/serial/earlycon.o
  LD [M]  drivers/usb/chipidea/ci_hdrc.o
  AR      drivers/usb/class/built-in.o
  CC [M]  drivers/usb/class/cdc-acm.o
building of '/nix/store/amljvqx27m2r7p2aw05if3qnkc65b5v8-linux-4.14.80.drv' timed out after 1800 seconds
error: build of '/nix/store/amljvqx27m2r7p2aw05if3qnkc65b5v8-linux-4.14.80.drv' failed
```
