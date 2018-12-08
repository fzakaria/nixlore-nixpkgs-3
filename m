From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Sat, 08 Dec 2018 16:33:10 +0000
Message-ID: <51613.rc240009502@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#discussion_r240009502
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -90,4 +90,13 @@ nodePackages // {
>      buildInputs = [ nodePackages.node-gyp-build ];
>    };
>  
> +  # https://github.com/NixOS/nixpkgs/issues/51614
> +  quassel-webserver = nodePackages.quassel-webserver.override {

This one got removed now from nixpkgs and should be removed here as well.
