From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tamzen: init at 1.11.4
Date: Fri, 15 May 2020 19:09:07 +0000
Message-ID: <87842.rc425996814@nixpkgs.nixlore.dev>
In-Reply-To: <87842.patch.c7551f47c279@nixpkgs.nixlore.dev>
References: <87842@nixpkgs.nixlore.dev> <87842.patch.c7551f47c279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87842#discussion_r425996814
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22057,6 +22057,8 @@ in
>  
>    tambura = callPackage ../applications/audio/tambura { };
>  
> +  tamzen = callPackage ../data/fonts/tamzen { inherit (buildPackages.xorg) mkfontscale; };

This isn't the right place for a font. Look for `### DATA` to find the "data" section, then follow the alphabetical order.
