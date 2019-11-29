From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 17:59:48 +0000
Message-ID: <74656.rc352218283@nixpkgs.nixlore.dev>
In-Reply-To: <74656.patch.b60d5692bf44@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev> <74656.patch.b60d5692bf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#discussion_r352218283
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,39 +1,27 @@
> [...]
> -      };
>      libfprint = fetchurl {
> -      url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/aff93e9921d1cff53d7c070944952ff9/libfprint-${version}.tar.xz";
> -      sha256 = "0v84pd12v016m8iimhq39fgzamlarqccsr7d98cvrrwrzrgcixrd";
> +      url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/1bba17b5daa130aa548bc7ea96dc58c4/libfprint-1.90.0.tar.xz";
> +      sha256 = "930f530df369ff874d7971f0b7c7bdb7c81597e91af4668694b98fe30b4b3371";
>      };
>    }.${pname};

same request here as https://github.com/NixOS/nixpkgs/pull/74656/files#r352218110
