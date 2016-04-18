From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Mon, 18 Apr 2016 11:11:47 +0000
Message-ID: <14789.c211333205@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-211333205
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe this is related somehow to ZFS indeed, but I'm not sure. Either way -- sounds not nice at all. You mentioned that you have updated -- if so I think you can at least revert by booting from 15.09 installation CD, mounting everything as you would do to install NixOS and then running `nixos-install` -- it would build 15.09 per your current configuration and re-install GRUB, hopefully fixing the problem.
