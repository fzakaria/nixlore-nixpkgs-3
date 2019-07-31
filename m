From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Wed, 31 Jul 2019 13:30:53 +0000
Message-ID: <65391.rc309220666@nixpkgs.nixlore.dev>
In-Reply-To: <65391.patch.0b32fc06aa63@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev> <65391.patch.0b32fc06aa63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r309220666
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24103,13 +24103,15 @@ in
> [...]
> -    stdenv = stdenv_32bit;
> -    gcc_32bit = pkgsi686Linux.gcc;
> -    inherit (gnome2) GConf;
> +  unity3d-2018-3-0f2 = callPackage ../development/tools/unity3d {
> +    versionFile = ../development/tools/unity3d/2018.3.0f2.nix;
>    };
>  
> -  urbit = callPackage ../misc/urbit { };

Was this a mistake?
