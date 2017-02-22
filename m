From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 02:46:17 +0000
Message-ID: <23050.c281552126@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281552126
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought, but maybe use a minimal linux iso to chroot into the partition. SOmething like Archlinux, it gives you arch-chroot which will mount /proc and other things to feel as if you are using an installed Linux, in a way. Go in and check /etc/fstab ?

Also I havent tried it, I wonder if you could mount the partition with a nixos usb and chroot into it and edit the configuration file and do a rebuild?
