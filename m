From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pepper: init at 0.5.0
Date: Wed, 08 Mar 2017 16:42:12 +0000
Message-ID: <23640.rc104961590@nixpkgs.nixlore.dev>
In-Reply-To: <23640.rc104952499@nixpkgs.nixlore.dev>
References: <23640@nixpkgs.nixlore.dev> <23640.rc104952499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23640#discussion_r104961590
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8751,6 +8751,8 @@ in {
>      };
>    };
>  
> +  pepper = callPackage ../development/python-modules/pepper { };

... and the file also shouldn't be in `python-modules`. Please check the current version of the manual (`nix-build doc`) for the guidelines on Python packages.
