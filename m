From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Wed, 17 May 2017 16:55:00 +0000
Message-ID: <25478.c302152698@nixpkgs.nixlore.dev>
In-Reply-To: <25478@nixpkgs.nixlore.dev>
References: <25478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478#issuecomment-302152698
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your device is not one of the ones that uses this firmware. See: https://github.com/winterheart/broadcom-bt-firmware/blob/master/DEVICES.md I believe your device uses firmware from [`firmwareLinuxNonfree`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix) which has some Broadcom firmware. (enableAllFirmware also adds this)
