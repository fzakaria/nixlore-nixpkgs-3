From: "Nick768" <Nick768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Wed, 11 Feb 2026 19:23:21 +0000
Message-ID: <42242.c3886482449@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-3886482449
X-GitHub-Login: Nick768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. For now I have enough of testing and not enough spare time anymore. I never got it booting. But my problem was I never found out how to get the stuff of the NIXOS_SD partition to the actual boot partition. I tried some of the stuff @jevankovich did like changing the FIRMWARE partition to the actual boot partition and editing commands in any file that tried to write to the boot folder of my NIXOS_SD. Only thing left: I have an SD card with a working bootloader on it and nothing else to boot my RPi from an external HDD. I could try to detach my HDD and make an USB Stick with only the F2FS root filesystem on it and check if that works... But not this week...
