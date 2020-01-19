From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] dotnetCorePackages updates and add missing netcore versions
Date: Sun, 19 Jan 2020 16:01:22 +0000
Message-ID: <77961.rc368304357@nixpkgs.nixlore.dev>
In-Reply-To: <77961.rc368261325@nixpkgs.nixlore.dev>
References: <77961@nixpkgs.nixlore.dev> <77961.rc368261325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77961#discussion_r368304357
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -215,7 +215,11 @@ in
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_2_2;
> +  dotnet-sdk = dotnetCorePackages.sdk_2_1;

Is it better to add top level attributes for each version or to override the attribute for specific packages only ?
