From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 22 Apr 2017 14:17:26 +0000
Message-ID: <22014.c296376170@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-296376170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use one from section "NixOS installation & configuration" from
> https://nixos.org/wiki/NixOS_on_ARM. Don't pick `linuxPackages_rpi`
> but rather `linuxPackages_latest`.

yes, that worked, thank you

also, the custom binary cache configuration can be ignored for aarch64
