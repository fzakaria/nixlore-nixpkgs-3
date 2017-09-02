From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot ignored
Date: Sat, 02 Sep 2017 23:41:10 +0000
Message-ID: <28251.c326775201@nixpkgs.nixlore.dev>
In-Reply-To: <28251@nixpkgs.nixlore.dev>
References: <28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28251#issuecomment-326775201
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also useful to fix a broken installation, e.g. when you broke your boot loader or something similar severe. Then you can boot from usb, run `nixos-install --chroot` and then do a rebuild, and everything works again.
