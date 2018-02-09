From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Fri, 09 Feb 2018 23:54:48 +0000
Message-ID: <34791.c364602923@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#issuecomment-364602923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34791&attempt_id=4ff65878-d5c9-4acd-b60a-43a1ae026407)

Partial log (click to expand)
```
  CC [M]  drivers/pci/hotplug/shpchp_hpc.o
  LD [M]  drivers/pci/hotplug/shpchp.o
  CC [M]  drivers/pci/hotplug/acpiphp_ibm.o
  CC      drivers/pci/pcie/aspm.o
  CC      drivers/pci/pcie/portdrv_core.o
  CC      drivers/pci/pcie/portdrv_pci.o
  CC      drivers/pci/pcie/portdrv_bus.o
  CC      drivers/pci/pcie/portdrv_acpi.o
building of ‘/nix/store/70w8ifg3wvndk7c47c4gnrkb6vghj8hf-linux-4.9.80.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/70w8ifg3wvndk7c47c4gnrkb6vghj8hf-linux-4.9.80.drv’ failed
```
