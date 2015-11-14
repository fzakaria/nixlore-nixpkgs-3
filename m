From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Sat, 14 Nov 2015 08:56:57 +0000
Message-ID: <11003.c156672258@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-156672258
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll report back when the machine becomes unutilized (and I can reboot without clamoring users) later today. Yes, the only things that change in `configuration.nix` are the digits in `pkgs.linuxPackages_x_y`. I literally just cursor over them in vim and press `^X` and `^A` as is appropriate :) One more thing. The `POOLbakemono` pool currently resides on just one vdev, which is a partition on an NVMe device. Maybe something specific to NVMe changed in recent kernels?
