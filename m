From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 11:02:55 +0000
Message-ID: <66313.rc311976704@nixpkgs.nixlore.dev>
In-Reply-To: <66313.rc311898449@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.rc311898449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311976704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
> @@ -1,5 +1,5 @@
>  # This module defines a NixOS installation CD that contains X11 and
> -# Plasma5.
> +# KDE 5.

Yeah that got there by accident
