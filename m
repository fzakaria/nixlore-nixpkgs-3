From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: Drop package and module and refer to jellyfin
Date: Wed, 01 May 2019 15:49:56 +0000
Message-ID: <60630.rc280114984@nixpkgs.nixlore.dev>
In-Reply-To: <60630.rc280052925@nixpkgs.nixlore.dev>
References: <60630@nixpkgs.nixlore.dev> <60630.rc280052925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60630#discussion_r280114984
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1437,7 +1437,7 @@ in
>  
>    elm-github-install = callPackage ../tools/package-management/elm-github-install { };
>  
> -  emby = callPackage ../servers/emby { };
> +  emby = throw "The Emby derivation has been removed, see jellyfin instead for a free software fork.";

@worldofpeace sorry I thought you meant to *not* use a throw, but just alias `emby` as `jellyfin`. In which case ignore my comment :smile:
