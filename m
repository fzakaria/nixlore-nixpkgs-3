From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sat, 26 Jun 2021 12:09:02 +0000
Message-ID: <82455.c868992131@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-868992131
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed now https://discourse.nixos.org/t/cant-boot-into-new-configuration-after-nix-rebuild-raspberry-pi3-b/7812/3?u=mic92 and used `uboot`, which seemed to work with the latest kernel as well. In my case the rpi3 kernel crashed each time after copying 15GB from my hdd to my backup drive. With the new kernel it seems to work.

This is my rpi3 configuration: https://github.com/Mic92/dotfiles/blob/45a1ac42df5492f2c5a720e753c5c4294618b737/nixos/modules/rpi3.nix
My kernel at the time of writing: 5.12.10
