From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Wed, 29 Apr 2020 21:40:14 +0000
Message-ID: <85225.rc417628927@nixpkgs.nixlore.dev>
In-Reply-To: <85225.patch.ca2145bdfc83@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.patch.ca2145bdfc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r417628927
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -28,29 +29,27 @@ let
> [...]
>    };
>  
> -  patches = [
> -    # https://github.com/nginx/unit/issues/357
> -    ./drop_cap.patch
> -  ];
> -
>    nativeBuildInputs = [ which ];

Please also reference the test here like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/ferm/default.nix#L30
