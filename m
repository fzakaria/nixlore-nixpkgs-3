From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.20 -> 4.25
Date: Thu, 15 Feb 2018 21:00:44 +0000
Message-ID: <34997.rc168606539@nixpkgs.nixlore.dev>
In-Reply-To: <34997.patch.2e45234acfb5@nixpkgs.nixlore.dev>
References: <34997@nixpkgs.nixlore.dev> <34997.patch.2e45234acfb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34997#discussion_r168606539
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12305,7 +12305,8 @@ with pkgs;
>  
>    softether_4_18 = callPackage ../servers/softether/4.18.nix { };
>    softether_4_20 = callPackage ../servers/softether/4.20.nix { };
> -  softether = softether_4_20;
> +  softether_4_25 = callPackage ../servers/softether/4.25.nix { };
> +  softether = softether_4_25;

Why do we have all these old versions?
