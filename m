From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76-acpi: install module through modules_install
Date: Sun, 20 Dec 2026 05:19:35 +0000
Message-ID: <604942.c7881077719@nixpkgs.nixlore.dev>
In-Reply-To: <604942@nixpkgs.nixlore.dev>
References: <604942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604942#issuecomment-7881077719
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all 7.3 builds are broken: 
- https://hydra.nixos.org/job/nixos/release-26.11/nixpkgs.linuxKernel.packages.linux_zen.system76-acpi.x86_64-linux/all
- https://hydra.nixos.org/job/nixos/release-26.11/nixpkgs.linuxKernel.packages.linux_7_3.system76-acpi.x86_64-linux/all
- https://hydra.nixos.org/job/nixos/release-26.11/nixpkgs.linuxKernel.packages.linux_xanmod_latest.system76-acpi.x86_64-linux/all
