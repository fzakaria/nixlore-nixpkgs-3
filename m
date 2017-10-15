From: "bmabsout" <bmabsout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Sun, 15 Oct 2017 20:57:25 +0000
Message-ID: <30422.c336741033@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-336741033
X-GitHub-Login: bmabsout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's part of firmware-linux-nonfree on debian, which is enabled in nixos when i do `hardware.enableRedistributableFirmware = true;` but even though it is loaded. it doesn't detect my usb. But in arch linux the usb is detected fine. Also the debian page shows the output of `modinfo rt2800usb | grep 5370` as not being empty. Sorry if im missing something I am new to this.
