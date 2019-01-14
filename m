From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciinema: 2.0.1 -> 2.0.2
Date: Mon, 14 Jan 2019 07:31:29 +0000
Message-ID: <53911.rc247399377@nixpkgs.nixlore.dev>
In-Reply-To: <53911.patch.66cf8c82aef3@nixpkgs.nixlore.dev>
References: <53911@nixpkgs.nixlore.dev> <53911.patch.66cf8c82aef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53911#discussion_r247399377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
> @@ -2,7 +2,7 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "asciinema";
> -  version = "2.0.1";
> +  version = "2.0.2";
>  
>    buildInputs = with python3Packages; [ nose ];

This belongs into `checkInputs`.
