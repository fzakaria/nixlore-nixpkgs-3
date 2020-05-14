From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: switch to 12
Date: Thu, 14 May 2020 17:51:09 +0000
Message-ID: <85764.rc425324973@nixpkgs.nixlore.dev>
In-Reply-To: <85764.patch.dff6cc0e51f8@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev> <85764.patch.dff6cc0e51f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764#discussion_r425324973
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4779,7 +4779,7 @@ in
>  
>    nixnote2 = libsForQt5.callPackage ../applications/misc/nixnote2 { };
>  
> -  nodejs = hiPrio nodejs-10_x;
> +  nodejs = hiPrio nodejs-12_x;
>  
>    nodejs-slim = nodejs-slim-10_x;

I think we should also change `nodejs-slim`?
