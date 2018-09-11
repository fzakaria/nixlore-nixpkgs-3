From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: refactor
Date: Tue, 11 Sep 2018 20:56:49 +0000
Message-ID: <46510.rc216819659@nixpkgs.nixlore.dev>
In-Reply-To: <46510.patch.2430a13bcaf9@nixpkgs.nixlore.dev>
References: <46510@nixpkgs.nixlore.dev> <46510.patch.2430a13bcaf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46510#discussion_r216819659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -0,0 +1,49 @@
> [...]
> +  environment.systemPackages = [
> +    # Include gparted for partitioning disks.
> +    pkgs.gparted
> +
> +    # Include some editors.
> +    pkgs.vim
> +    pkgs.bvi # binary editor
> +    pkgs.joe

Do we need `joe` and `bvi`?
