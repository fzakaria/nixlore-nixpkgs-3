From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Wed, 27 Jun 2018 03:53:35 +0000
Message-ID: <42610.rc198360063@nixpkgs.nixlore.dev>
In-Reply-To: <42610.rc198326449@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.rc198326449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r198360063
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -27,47 +18,15 @@ with lib;
>      synaptics.enable = true;

I agree. I didn't want to make any major functionality changes right now.
Running as non-root is major enough for a single PR and warrants consideration purely on it's own rights.
