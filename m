From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Wed, 18 Feb 2015 23:34:52 +0000
Message-ID: <6265.c74972120@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-74972120
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be of interest here as well. It seems an image based on 96d6344  ([comment](https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-74645168)) doesn't boot with UEFI, but an image based on 2d19af84de ([comment](https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-74961931)) does boot. Do note that these are not the standard grub-based images, but syslinux-based images. The same problems have popped up for syslinux-based images as described in this thread.
