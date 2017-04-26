From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update my pkgs
Date: Wed, 26 Apr 2017 07:54:28 +0000
Message-ID: <25206.rc113386667@nixpkgs.nixlore.dev>
In-Reply-To: <25206.rc113257837@nixpkgs.nixlore.dev>
References: <25206@nixpkgs.nixlore.dev> <25206.rc113257837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25206#discussion_r113386667
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13191,8 +13191,6 @@ with pkgs;
>      inherit (gnome2) libgnomeui GConf;
>    };
>  
> -  cortex = callPackage ../applications/misc/cortex { };
> -

Done and pushed.
