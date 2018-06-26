From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Tue, 26 Jun 2018 23:22:18 +0000
Message-ID: <42610.rc198326449@nixpkgs.nixlore.dev>
In-Reply-To: <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.patch.b48a82f5e7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r198326449
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -27,47 +18,15 @@ with lib;
>      synaptics.enable = true;

Shouldn't this be `libinput`? I don't think it's a default for plasma5.
