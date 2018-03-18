From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Sun, 18 Mar 2018 16:35:04 +0000
Message-ID: <32553.c374013956@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-374013956
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, after `sudo dd if=sopine-u-boot-sunxi-with-spl.bin of=/dev/mmcblk1 bs=8k seek=1` that your prebuilt u-boot for SOPINE works.

I don't see any need for split bin/itb files, though I don't know if there *are* any needs. When previously building u-boot, I was catting them together anyway.

Unless you tell me otherwise, I'll leave it to you to close the PR.
