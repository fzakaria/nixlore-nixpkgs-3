From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sat, 27 May 2017 11:27:09 +0000
Message-ID: <26152.rc118819060@nixpkgs.nixlore.dev>
In-Reply-To: <26152.patch.e7530e6a5a1d@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev> <26152.patch.e7530e6a5a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#discussion_r118819060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18640,49 +18640,57 @@ with pkgs;
> [...]
> +      v4lSupport = true;
> +      gsmSupport = true;
> +      gphoto2Support = true;
> +      ldapSupport = true;
> +    };
> +
> +    stable = base.override { wineRelease = "stable"; };
> +    snstable = base.override { wineRelease = "unstable"; };

typo
