From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: How to use usb smart cards (yubikey) with GnuPG?
Date: Sun, 10 Jan 2016 02:00:42 +0000
Message-ID: <12277.c170300405@nixpkgs.nixlore.dev>
In-Reply-To: <12277@nixpkgs.nixlore.dev>
References: <12277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12277#issuecomment-170300405
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if lsusb doesnt see anything its wrong at lowest level.  do you see any messages relating to it in dmesg?  maybe do a dmesg -c before hand to be sure.
