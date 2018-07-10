From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System mostly broken after nix-channel --update
Date: Tue, 10 Jul 2018 04:34:01 +0000
Message-ID: <42831.c403697301@nixpkgs.nixlore.dev>
In-Reply-To: <42831@nixpkgs.nixlore.dev>
References: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831#issuecomment-403697301
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Oh, I thought no systemd-boot automatically meant no UEFI. I just looked
>   in /boot and found the efi folder.

GRUB works in both UEFI and legacy mode.

So when you boot up, can you tell if you have actually booted into the latest generation or an older one?
