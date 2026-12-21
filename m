From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76-acpi: install module through modules_install
Date: Mon, 21 Dec 2026 16:48:19 +0000
Message-ID: <604942.c7919612501@nixpkgs.nixlore.dev>
In-Reply-To: <604942@nixpkgs.nixlore.dev>
References: <604942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604942#issuecomment-7919612501
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux

❌ 3 packages failed to build:
- linuxPackages_latest.system76-acpi (linuxKernel.packages.linux_7_3.system76-acpi)
- linuxPackages_xanmod_latest.system76-acpi (linuxKernel.packages.linux_xanmod_latest.system76-acpi, - linuxPackages_xanmod_stable.system76-acpi)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)

✅ 5 packages built:
- linuxKernel.packages.linux_6_1.system76-acpi
- linuxKernel.packages.linux_6_12.system76-acpi
- linuxPackages.system76-acpi (linuxKernel.packages.linux_6_18.system76-acpi)
- linuxKernel.packages.linux_6_6.system76-acpi
- linuxPackages_xanmod.system76-acpi (linuxKernel.packages.linux_xanmod.system76-acpi)

Just the 7.3 kernel ones failed. Hopefully it will get fixed upstream when system76 starts using 7.3 or 7.4 when one is marked as LTS.

6.1, 6.6, 6.12 and 6.18 work.
