From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu.conf doesn't point to UEFI
Date: Sat, 22 Jul 2017 12:45:29 +0000
Message-ID: <25209.c317181264@nixpkgs.nixlore.dev>
In-Reply-To: <25209@nixpkgs.nixlore.dev>
References: <25209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25209#issuecomment-317181264
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.
The new option, virtualisation.libvirtd.qemuOvmf is very good!
However, at least in my environment, VMs with OVMF by this option were not working. It seems to use too old OVMF in nixpkgs. I attempted to use edk2 at github newest rev 1683ecec41a7c944783c51efa75375f1e0a71d08 now and VMs are running fine now.
So, for qemu with OVMF, it should be update the OVMF's version in nixpkgs.
