From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 01:20:44 +0000
Message-ID: <86376.rc418374744@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc417864507@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc417864507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r418374744
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/generic.nix b/pkgs/tools/networking/v2ray/generic.nix
> @@ -13,7 +13,7 @@ let
>      pname = "v2ray-core";
>      inherit version src;
>  
> -    modSha256 = "11gsncy3449a7y6w6pr7acqabyj2q2a1q52f8fcl5cdz1vjbmmxi";

Moved - that was the one I did by hand to test :)
