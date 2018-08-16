From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eagle: 7.7 -> 9.1.2
Date: Thu, 16 Aug 2018 08:19:17 +0000
Message-ID: <44951.rc210512330@nixpkgs.nixlore.dev>
In-Reply-To: <44951.rc210511995@nixpkgs.nixlore.dev>
References: <44951@nixpkgs.nixlore.dev> <44951.rc210511995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44951#discussion_r210512330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20805,7 +20805,9 @@ with pkgs;
>  
>    adms = callPackage ../applications/science/electronics/adms { };
>  
> -  eagle = callPackage ../applications/science/electronics/eagle { };
> +  eagle7 = callPackage ../applications/science/electronics/eagle/eagle7.nix { };

Have you checked, that the old version is still functional?
