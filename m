From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Sat, 18 May 2019 16:13:53 +0000
Message-ID: <60422.c493688487@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-493688487
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr could you have another look at this? I think I have addressed all the comments and it is ready for testing/review now that it is working for me.

I would maybe like to move the renaming  `bcm*.dtb` from `linux-rpi.nix` and `device-tree/raspberrypi.nix` into a shared place, maybe in the device-tree folder?
