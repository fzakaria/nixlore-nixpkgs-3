From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 09 Feb 2019 21:22:50 +0000
Message-ID: <22014.c462080576@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-462080576
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only true when using the non-mainline `linuxPackages_rpi` which uses the raspberry pi foundation kernel instead of the mainline Linux kernel. This wouldn't fix the default built image, and wouldn't fix it for users using the mainline kernel. (In case you didn't know, the aarch64 image is generic, it can be used across a range of different aarch64 SBCs.)

Though, I'm sure that if you were to open a PR with this addition, it would be an easy merge.
