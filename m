From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:48:16 +0000
Message-ID: <23050.c281634500@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281634500
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I know what ya mean but boot contains the kernel so if you delete and then reboot then even no fail won't work. 

I came from Arch so I know if I wanted to delete everything in boot I could either arch-chroot or boot and delete everything in boot; then use pacman to install kernel then run mkinitcpio
