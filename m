From: "Fractal147" <Fractal147@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Fri, 21 Jul 2023 11:51:39 +0000
Message-ID: <7132.c1645460984@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-1645460984
X-GitHub-Login: Fractal147
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this still happens on `nixos-minimal-23.05-x86_64` (`23.05.2084.08700de174b`), and an Asus transformer T100HA. Setting line 2 of `EFI/boot/grub.cfg` to ` set textmode=true` allows it to be usable, but yeah nothing apart from arrow keys (slowly) worked in graphical grub - everything else crashed to reboot. Reopen?
