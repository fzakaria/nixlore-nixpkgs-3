From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 18:16:30 +0000
Message-ID: <80036.rc379034034@nixpkgs.nixlore.dev>
In-Reply-To: <80036.rc379032893@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev> <80036.rc379032893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#discussion_r379034034
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -66,12 +66,11 @@ in rec {
> [...]
>          (all nixos.tests.firefox)
> -        (all nixos.tests.firefox-esr)
> +        #(all nixos.tests.firefox-esr)
>          (all nixos.tests.firewall)
>          (all nixos.tests.fontconfig-default-fonts)
>          (all nixos.tests.gnome3-xorg)
>          (all nixos.tests.gnome3)
> -        (all nixos.tests.pantheon)

Given the complexity of the pantheon ecosystem and the fact that it is one test, I am +1 on putting pantheon back.
