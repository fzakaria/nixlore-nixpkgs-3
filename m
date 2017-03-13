From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SteamCMD
Date: Mon, 13 Mar 2017 11:37:17 +0000
Message-ID: <23719.c286083571@nixpkgs.nixlore.dev>
In-Reply-To: <23719@nixpkgs.nixlore.dev>
References: <23719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23719#issuecomment-286083571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I remember, Steam is a bit annoying to run ina NixOS-like environment. It requires a FHS-compliant system, and "patchelf"-ing doesn't work because it checksums itself.

There is a different way to deal with steam and similar packages, but I don't remember perfectly. Googling, I found some links:

Closed Issue #11227 (https://github.com/NixOS/nixpkgs/issues/11227)

https://nixos.org/wiki/Steam
http://sandervanderburg.blogspot.com.br/2013/09/composing-fhs-compatible-chroot.html
https://git.stoo.org/infra/nixpkgs/commit/28d8e938714a77af473a549e647e07573cc4b959
https://marc.info/?l=nix-commits&m=142316268901580&w=1
