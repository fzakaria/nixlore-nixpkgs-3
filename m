From: "perojas3" <perojas3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Thu, 31 Dec 2026 00:32:14 +0000
Message-ID: <606604.c8239410479@nixpkgs.nixlore.dev>
In-Reply-To: <606604@nixpkgs.nixlore.dev>
References: <606604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606604#issuecomment-8239410479
X-GitHub-Login: perojas3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this please be backported to release-26.11?
xone 0.5.8 fails to build there with kernel 7.4, throws an error `implicit declaration of function 'snd_card_free_on_error'`.
This blocks nixos-rebuild when `hardware.xone.enable = true` on that kernel version.
