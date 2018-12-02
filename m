From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb_modeswitch-data and udev rules missing
Date: Sun, 02 Dec 2018 18:55:19 +0000
Message-ID: <11647.c443532519@nixpkgs.nixlore.dev>
In-Reply-To: <11647@nixpkgs.nixlore.dev>
References: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647#issuecomment-443532519
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, the rules doesn't seems to work. I am using a Logitech G920 which is configured by usb_modeswitch.

I added usb-modeswitch-data to the udev rules, it shows up in /etc/udev but nothing gets applied.

It look like the package is missing something
