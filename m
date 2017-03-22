From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: fix useOSProber when installing grub as EFI
Date: Wed, 22 Mar 2017 20:16:48 +0000
Message-ID: <24206.c288525443@nixpkgs.nixlore.dev>
In-Reply-To: <24206@nixpkgs.nixlore.dev>
References: <24206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24206#issuecomment-288525443
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this works for me on the following system with os-prober and grub changes cherry-picked (had to switch to stable since opening the issue):

- System: 16.09.git.56f5338 (Flounder)
- Nix version: nix-env (Nix) 1.11.7
- Nixpkgs version: 16.09.1836.067e66a

with my Debian and Windows installations being detected, added to grub menus and booting without any issues. I can also try testing against unstable with this pr merged in, just let me know.

Thanks again for working on this!
