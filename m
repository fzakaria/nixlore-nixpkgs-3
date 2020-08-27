From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 27 Aug 2020 03:59:49 +0000
Message-ID: <63720.c681353560@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-681353560
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone been successful setting up a Wayland compositor? I'm using https://hydra.nixos.org/build/125030040.
> 
> ![IMG_20200812_230338](https://user-images.githubusercontent.com/34393802/90068324-c4308f80-dcf0-11ea-9a07-c7342d9dda70.jpg)
> 
> 
> 
> Edit: See https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi, "With GPU".

I have! I think you need to set dtoverlay=vc4-fkms-v3d in config.txt if you're using the raspberry pi loader. See https://github.com/matthewbauer/nixiosk/blob/master/hardware/raspberrypi.nix for the config.
