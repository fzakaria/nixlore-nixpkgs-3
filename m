From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb_modeswitch-data and udev rules missing
Date: Sun, 29 Jul 2018 11:55:41 +0000
Message-ID: <11647.c408671305@nixpkgs.nixlore.dev>
In-Reply-To: <11647@nixpkgs.nixlore.dev>
References: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647#issuecomment-408671305
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that is done and now you can enable udev rules with ``hardware.usbWwan.enable=true;``.
