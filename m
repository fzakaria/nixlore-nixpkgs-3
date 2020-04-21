From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Tue, 21 Apr 2020 21:56:09 +0000
Message-ID: <61718.c617434741@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-617434741
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still trying to restore my system...

I noticed that `/boot/EFI/NixOS-boot/grubx64.efi` hasn't been touched -- it still has a timestamp of `Mar 15 2019`. Shouldn't that be replaced?
