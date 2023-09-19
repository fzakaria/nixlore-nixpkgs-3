From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use fallback mechanism in GRUB to automatically recover unbootable system
Date: Tue, 19 Sep 2023 17:56:19 +0000
Message-ID: <26332.c1726230878@nixpkgs.nixlore.dev>
In-Reply-To: <26332@nixpkgs.nixlore.dev>
References: <26332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26332#issuecomment-1726230878
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I end up with a non-bootable system semi-frequently (often messing with hardware or kernel options on my several nixos Raspberry Pis). This would be *really* nice (my Pi4 uses grub, so if grub is required it may still be possible).

EDIT: Currently dealing with this with a remote headless Pi and `nixos-rebuild switch`ed without trouble but seems lost after I attempted to reboot. Going to be a few weeks before I can travel to the device and manually revert the boot option.
