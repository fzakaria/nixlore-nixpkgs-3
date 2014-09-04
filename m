From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub 2 regression: nixos-rebuild switch fails to install grub (with zfs) on lvm device/s
Date: Thu, 04 Sep 2014 15:43:25 +0000
Message-ID: <3966.c54497241@nixpkgs.nixlore.dev>
In-Reply-To: <3966@nixpkgs.nixlore.dev>
References: <3966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3966#issuecomment-54497241
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you just need to name your devices using a proper device path so that grub can look them up. I have no idea why this was working before.

ata-Samsung_SSD_840_PRO_Series_SERIALID2 -> /dev/disk/by-id/ata-Samsung_SSD_840_PRO_Series_SERIALID2
