From: "erobl" <erobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 07 Feb 2019 00:54:31 +0000
Message-ID: <22014.c461249073@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461249073
X-GitHub-Login: erobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's the Raspberry Pi 3 A+, I had a typo there. I used the image that was built on hydra, specifically `nixos-sd-image-18.09.2102.38a99219f3c-aarch64-linux.img`, [this one](https://hydra.nixos.org/build/88316353). How would I know if it booted up to u-boot? I had it plugged into a serial to USB cable and it gave me no output.

Edit: I should probably mention that raspbian itself (which I have tested and does boot on my device) has no separate dtb files for the 3 A+, so it might be a case of just pointing to the right one.
