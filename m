From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 13:01:19 +0000
Message-ID: <29949.rc142005757@nixpkgs.nixlore.dev>
In-Reply-To: <29949.patch.cdd5176fe243@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.patch.cdd5176fe243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142005757
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,31 @@ let
>      '';
>    };
>  
> +  lua-iconv = buildLuaPackage rec {
> +    name = "luaiconv-${version}";

Update this too please.
