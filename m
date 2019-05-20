From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Mon, 20 May 2019 17:26:51 +0000
Message-ID: <61718.c494078873@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-494078873
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also a small hint. If you use recent NixOS installation usb stick, then you could boot from it, choose refind in menu, then choose bootx64 entry it will load directry to your nixos installation, so there is no real need for nixos-enter tricks
