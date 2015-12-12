From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usb_modeswitch-data and udev rules missing
Date: Sat, 12 Dec 2015 11:14:22 +0000
Message-ID: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to that: https://github.com/NixOS/nixpkgs/issues/11197

I found that usb-modeswitch is provided with usb-modeswitch-data  (on http://www.draisberghof.de/usb_modeswitch/). usb-modeswitch-data package contains data for modems and udev rules as well to activate modems (switch usb from usb-storage mode to modem-mode).

usb-modeswitch-data package is missing from nixos. I think would be nice to add this :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11647
