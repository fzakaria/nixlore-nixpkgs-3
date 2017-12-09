From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix on gentoo: uim and gtk+
Date: Sat, 09 Dec 2017 16:10:59 +0000
Message-ID: <32491.c350482390@nixpkgs.nixlore.dev>
In-Reply-To: <32491@nixpkgs.nixlore.dev>
References: <32491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32491#issuecomment-350482390
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used uim. This is what nixos does when you enable the module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/uim.nix

The module also depends on https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/default.nix

Maybe a module in [home-manager](https://github.com/rycee/home-manager/) could be written to achieve the same outside of nixos.
