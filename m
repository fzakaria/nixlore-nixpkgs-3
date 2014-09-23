From: "FrozenCow" <FrozenCow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Tue, 23 Sep 2014 08:04:45 +0000
Message-ID: <2100.c56487216@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-56487216
X-GitHub-Login: FrozenCow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be very convenient if syslinux could be used and a simple `dd` can
write the image to an USB disk. Tools like unetbootin feel a bit hacky
since it replaces the existing bootloader and boot configuration with one
of unetbootin.

It would also allow me to add NixOS to DriveDroid, which makes it possible
to run/install NixOS on a PC using an Android phone. It will be as simple
as choosing NixOS from a list, wait for the download to finish, choosing
the NixOS image to host over USB and booting the PC.

I'm willing to dig into this a bit more, but I need some pointers on where
to start with the integration of syslinux.
