From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] dotnetCorePackages updates and add missing netcore versions
Date: Sun, 19 Jan 2020 07:17:09 +0000
Message-ID: <77961.rc368271542@nixpkgs.nixlore.dev>
In-Reply-To: <77961.rc368261325@nixpkgs.nixlore.dev>
References: <77961@nixpkgs.nixlore.dev> <77961.rc368261325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77961#discussion_r368271542
X-GitHub-Login: jonringer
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

I think having `dotnet-sdk_2` and `dotnet-sdk_3` top level attrs makes sense
