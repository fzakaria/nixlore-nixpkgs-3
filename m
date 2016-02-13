From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware-nonfree does not contain the ipw2200-firmware
Date: Sat, 13 Feb 2016 20:07:26 +0000
Message-ID: <12980.c183746200@nixpkgs.nixlore.dev>
In-Reply-To: <12980@nixpkgs.nixlore.dev>
References: <12980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12980#issuecomment-183746200
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want http://ipw2200.sourceforge.net/firmware.php firmware v3.1.

It looks like the firmware was depreciated or never made it into the firmware tree and/or no one has used enableIntel2200BGFirmware for a very long time.
https://git.kernel.org/cgit/linux/kernel/git/firmware/linux-firmware.git/tree/

Do you mind me asking the date of manufacturer of your machine? I'm guessing it's from last century?
