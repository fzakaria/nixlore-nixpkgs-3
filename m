From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raspberrypi-bootloader: allow custom target directory and support 64-bit Raspberry Pi 3
Date: Tue, 25 Sep 2018 02:41:34 +0000
Message-ID: <47250.c424188883@nixpkgs.nixlore.dev>
In-Reply-To: <47250@nixpkgs.nixlore.dev>
References: <47250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47250#issuecomment-424188883
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit that configures the initrd when not using U-Boot. I have had this in my local config for a long time, but I decided to add it to this PR because, AFAIK, it is not possible to boot directly from the RPi bootloader without this line. This seems to mean that either no one uses the RPi bootloader directly, or everyone has figured out the workaround and applied it to their own config.
