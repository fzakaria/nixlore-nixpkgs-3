From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 20 Nov 2020 02:05:13 +0000
Message-ID: <63720.c730798330@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-730798330
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the current status of loading from usb support? I've just ordered an USB-to-sata adapter and wonder if I could boot from SSD using it

I booted my rpi4 from raspbian recently and updated the firmware, and now it happily boots nixos off USB. Unsure if there's a way to update the firmware from nixos, but this was good enough for me.
