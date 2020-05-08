From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] U-Boot: add Pi4 variants and support in uboot-builder
Date: Fri, 08 May 2020 22:06:40 +0000
Message-ID: <87244.c626041371@nixpkgs.nixlore.dev>
In-Reply-To: <87244@nixpkgs.nixlore.dev>
References: <87244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87244#issuecomment-626041371
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I checked uboot and pi4 didn't mix well. Has this changed recently? See:

- https://github.com/NixOS/nixpkgs/pull/70796
- https://github.com/lategoodbye/rpi-zero/issues/43


I tried a bunch of things to get rpi4 64-bit u-boot to work, but ended up having to just use the rpi kernel loader.
