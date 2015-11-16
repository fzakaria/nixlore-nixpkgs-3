From: "keithbusch" <keithbusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Mon, 16 Nov 2015 15:47:26 +0000
Message-ID: <11003.c157074881@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-157074881
X-GitHub-Login: keithbusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with using zfs with nvme, so I might be off base here. If the "udev" params are not helping (which I thought were for systemd), try adding "rootdelay=120" instead.
