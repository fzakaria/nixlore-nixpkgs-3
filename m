From: "hyphon81" <hyphon81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu.conf doesn't point to UEFI
Date: Sat, 22 Jul 2017 13:09:17 +0000
Message-ID: <25209.c317182747@nixpkgs.nixlore.dev>
In-Reply-To: <25209@nixpkgs.nixlore.dev>
References: <25209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25209#issuecomment-317182747
X-GitHub-Login: hyphon81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In not modified pkgs, I was failed to boot from iso files(ubuntu 16.04 and CentOS 7) on NixOS.
I'm using this NixOS version.
```
$ nixos-version
17.03.1556.4d1e1d07f9 (Gorilla)
```
Previously, the QEMU virtual machine's video console were black out and nothing to do when I used QEMU with OVMF.
And I switched edk2 version to newest, then virtual machines are running fine.
So, it caused by edk2(OVMF)'s version change to run VMs with OVMF. At least, I think this is not wrong...
