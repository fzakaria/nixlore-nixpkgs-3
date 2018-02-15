From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.20 -> 4.25
Date: Thu, 15 Feb 2018 21:13:10 +0000
Message-ID: <34997.rc168609542@nixpkgs.nixlore.dev>
In-Reply-To: <34997.rc168606539@nixpkgs.nixlore.dev>
References: <34997@nixpkgs.nixlore.dev> <34997.rc168606539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34997#discussion_r168609542
X-GitHub-Login: rick68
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

17.09 branch does not contain version 4.20 that does not sure the 4.18 config files that works well
