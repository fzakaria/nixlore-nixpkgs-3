From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live media on Dell XPS 15 9570. 18.09 and 19.09pre won't boot. 17.09 boots but cannot start display manager.
Date: Wed, 01 May 2019 10:01:16 +0000
Message-ID: <56514.c488248135@nixpkgs.nixlore.dev>
In-Reply-To: <56514@nixpkgs.nixlore.dev>
References: <56514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56514#issuecomment-488248135
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to boot the live NixOS, from a USB stick, on my dell XPS 15 9750. Have a look at [my install guide](https://github.com/JosephLucas/nixos).

> On hardware config menu (F2 while booting):
> * Deactivate RAID and activate AHCI instead. Otherwise the live NIXOS won't see the RAID device before installation.
> * For recent BIOS version (e.g. 1.8.1) _Enable Legacy Option ROMs_ in _Settings -> General -> Advanced Boot Options_.
> * Switch off secure boot.
> 
> In some cases, _legacy mode_ might be useful to boot on the live USB.
> 
> You may need to boot twice to see the USB in the list of bootloaders, first boot seems to detect the USB bootloader but do not show it.
> 
> On bootloader menu (F12 while booting), select the USB stick.
