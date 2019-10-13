From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: Add Raspberry Pi 4 build
Date: Sun, 13 Oct 2019 15:11:29 +0000
Message-ID: <70796.c541426773@nixpkgs.nixlore.dev>
In-Reply-To: <70796@nixpkgs.nixlore.dev>
References: <70796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-541426773
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gave this a whirl, changing `nixos/modules/system/boot/loader/raspberrypi/uboot-builder.{nix,sh}` to accommodate it. Unfortunately, I got stuck at the rainbow boot screen, so I cannot confirm this working.
