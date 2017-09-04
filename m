From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot ignored
Date: Mon, 04 Sep 2017 22:11:34 +0000
Message-ID: <28251.c327033697@nixpkgs.nixlore.dev>
In-Reply-To: <28251@nixpkgs.nixlore.dev>
References: <28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28251#issuecomment-327033697
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that on Arch Linux, `nixos-install` and `nixos-install --chroot` are two separate tools, `pacstrap` and `arch-chroot`, which would at least make it easier to test this skipping all that mount point checking, as well as more flexible. And it would also prevent the confusion on what `--chroot` does in the first place. 😉
