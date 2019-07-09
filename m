From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Tue, 09 Jul 2019 22:40:43 +0000
Message-ID: <22014.c509836480@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-509836480
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>To add some precision, the raspberry pi firmware files, and what they boot, have to be on a FAT32 partition. When the Raspberry Pi is used in conjunction with U-Boot, this means that U-Boot has to be on the FAT32 partition.

~~I'm not sure what exactly do you mean, but it's possible to [get rid of FAT32 partition completely for NixOS on Raspberry Pi](https://nixos.wiki/wiki/NixOS_on_ARM#Disable_use_of_.2Fboot_partition) (I confirm, it works for me).~~ Also, there is a https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-290152982 in this thread.
