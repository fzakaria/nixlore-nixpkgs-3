From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update my pkgs
Date: Tue, 25 Apr 2017 17:21:48 +0000
Message-ID: <25206.rc113257837@nixpkgs.nixlore.dev>
In-Reply-To: <25206.patch.3759dc5a762a@nixpkgs.nixlore.dev>
References: <25206@nixpkgs.nixlore.dev> <25206.patch.3759dc5a762a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25206#discussion_r113257837
X-GitHub-Login: Mic92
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

a comment in the commit, why this was removed, would be nice.
