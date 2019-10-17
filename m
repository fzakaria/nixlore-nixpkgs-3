From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /boot/config.txt related questions for Raspberry Pi
Date: Thu, 17 Oct 2019 04:22:51 +0000
Message-ID: <67792.c542993786@nixpkgs.nixlore.dev>
In-Reply-To: <67792@nixpkgs.nixlore.dev>
References: <67792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67792#issuecomment-542993786
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that in 19.09, for [my config](https://source.mcwhirter.io/craige/mio-ops/src/branch/master/Hardware/raspberry_pi_3_model_B.nix#L30) at least,  `boot.loader.raspberryPi.firmwareConfig` is not writing `config.txt` on any of the Pi 3's.
