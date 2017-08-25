From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacheck : init at 0.20.0
Date: Fri, 25 Aug 2017 08:46:24 +0000
Message-ID: <28531.rc135211327@nixpkgs.nixlore.dev>
In-Reply-To: <28531.patch.2131b0925a48@nixpkgs.nixlore.dev>
References: <28531@nixpkgs.nixlore.dev> <28531.patch.2131b0925a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28531#discussion_r135211327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -71,6 +71,32 @@ let
>      };
>    };
>  
> +  luacheck = buildLuaPackage rec {

For lua packages, your approach is fine. 
We do no have too much lua packages to worry about the size of this file.
