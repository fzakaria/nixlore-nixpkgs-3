From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 13:30:26 +0000
Message-ID: <53300.rc244999479@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc244979773@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc244979773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r244999479
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20805,7 +20805,45 @@ in
>  
>    openmw-tes3mp = libsForQt5.callPackage ../games/openmw/tes3mp.nix { };
>  
> -  openra = callPackage ../games/openra { lua = lua5_1; };
> +  inherit (

I have moved that code into its own file, so now it is just a one liner in `all-packages.nix`.
