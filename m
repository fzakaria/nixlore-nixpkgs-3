From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb_modeswitch-data and udev rules missing
Date: Tue, 10 May 2016 21:04:11 +0000
Message-ID: <11647.c218290894@nixpkgs.nixlore.dev>
In-Reply-To: <11647@nixpkgs.nixlore.dev>
References: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647#issuecomment-218290894
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once master goes to nixpkgs-unstable you will be able to use `services.udev.packages = with pkgs; [ usb-modeswitch-data ];`. It will install the udev rules on the next `nixos-rebuild switch`.
