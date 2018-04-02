From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Mon, 02 Apr 2018 18:56:07 +0000
Message-ID: <38342.c378010516@nixpkgs.nixlore.dev>
In-Reply-To: <38342@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#issuecomment-378010516
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One general note. Wouldn't it be possible to add this to the existing [raspberry pi loader](https://github.com/bkchr/nixpkgs/tree/master/nixos/modules/system/boot/loader/raspberrypi)? There seems to be a lot of duplication.

I was thinking that updating u-boot could just be an option that can be disabled so behavior would be similar as it is now.
