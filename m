From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sun, 14 Jul 2019 07:53:42 +0000
Message-ID: <64551.rc303232045@nixpkgs.nixlore.dev>
In-Reply-To: <64551.rc303231831@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev> <64551.rc303231831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#discussion_r303232045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10553,6 +10553,8 @@ in
>  
>    gdal_1_11 = callPackage ../development/libraries/gdal/gdal-1_11.nix { };
>  
> +  gdal_2_4_0 = callPackage ../development/libraries/gdal/2.4.0.nix { };

not also the filename can then be 2.nix. That way it doesn't have to change in case of version bumps. By the way, the latest release is 2.4.2.
