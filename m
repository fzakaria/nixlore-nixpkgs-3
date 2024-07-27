From: "aboode95" <aboode95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Sat, 27 Jul 2024 06:16:17 +0000
Message-ID: <55332.c2253813737@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-2253813737
X-GitHub-Login: aboode95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> boot.loader.efi.canTouchEfiVariables = true;

Thank you @orivej! This solved an issue that I was having regarding new generations not being added to GRUB menu or new generations not being booted into. I had posted about this issue on [NixOS discourse here](https://discourse.nixos.org/t/nixos-rebuild-switch-isnt-updating-the-grub-menu-with-new-generations/49650?u=aboode95).
