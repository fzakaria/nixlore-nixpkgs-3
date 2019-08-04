From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sun, 04 Aug 2019 10:23:49 +0000
Message-ID: <64985.c517991367@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517991367
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok!

progress

i was an idiot and had `hardware.sand.enable = false;` for some reason

```
[thedavidmeister@nixos:~]$ sudo scanimage -L
device `utsushi:esci:usb:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.0' is a EPSON Epson_ES-60W 
device `v4l:/dev/video0' is a Noname BisonCam, NB Pro: BisonCam, NB  virtual device

```
