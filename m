From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Sat, 31 Aug 2019 09:53:19 +0000
Message-ID: <67792.c526817570@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-526817570
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried using overlays on a RPI3 but did not succeed so far on aarch64. My understanding is that the overlay feature, as it works flawlessly in raspian or arch, is only supported by the 32bit raspberrypi Linux kernel right now. I tried to compile a new device tree (with dtc) on aarch64 by including/merging the required overlays but this just left me with a kernel that didn't boot. I would be awesome to have that feature in NixOS at some point.
