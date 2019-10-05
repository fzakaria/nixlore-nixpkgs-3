From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Sat, 05 Oct 2019 05:32:03 +0000
Message-ID: <70372.rc331733665@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331696038@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331696038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331733665
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    libyaml
> +    qt4
> +  ]
> +    ++ lib.optionals (pythonSupport) [
> +      pythonEnv
> +    ]
> +  ;
> +  wafConfigureFlags = [

Same as [here](https://github.com/NixOS/nixpkgs/pull/70372/files/e86ef91b58d23d28c327b59c9ed4b6041bd8c9cb#r331733095).
