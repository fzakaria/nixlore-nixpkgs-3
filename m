From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Wed, 02 Dec 2015 02:36:55 +0000
Message-ID: <11276.c161160598@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-161160598
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm now getting this same error using an Intel 535 120GB SSD, which is not on the blacklist.

(edit: yep, I can't even get through the `nixos-install` process with this Intel 535. Setting `libata.force=noncq` on the Grub boot line for the USB boot disk makes no difference.)
