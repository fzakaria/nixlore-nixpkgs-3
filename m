From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub + efi broken
Date: Wed, 14 Sep 2016 15:23:54 +0000
Message-ID: <16374.c247050379@nixpkgs.nixlore.dev>
In-Reply-To: <16374@nixpkgs.nixlore.dev>
References: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374#issuecomment-247050379
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand well, the `device` attribute is required to write to the MBR, so "nodev" is correct.

My installation also works with Grub and UEFI, I had a setup initially similar to @avnik's (https://github.com/avnik/nixos-configs/blob/master/common/efi.nix), now I am working on properly cloning the ESP partitions (see #18584).
