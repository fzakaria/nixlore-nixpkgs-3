From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Sun, 04 Nov 2018 10:24:29 +0000
Message-ID: <47009.rc230583003@nixpkgs.nixlore.dev>
In-Reply-To: <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev> <47009.patch.fa9048664b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#discussion_r230583003
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3545,6 +3545,9 @@ in {
>  
>    odfpy = callPackage ../development/python-modules/odfpy { };
>  
> +  openrazer        = callPackage ../os-specific/linux/openrazer/pylib.nix { };

The expressions need to move under `pkgs/development/python-modules/*`.
Also, fix indentation.
