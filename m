From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter: 3.5 -> 3.7
Date: Sat, 01 Jun 2019 08:19:29 +0000
Message-ID: <62352.rc289597495@nixpkgs.nixlore.dev>
In-Reply-To: <62352.patch.138fd34f2433@nixpkgs.nixlore.dev>
References: <62352@nixpkgs.nixlore.dev> <62352.patch.138fd34f2433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62352#discussion_r289597495
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchzip }:
>  
>  let
> -  version = "3.5";
> +  version = "3.7";
>  in fetchzip {
>    name = "inter-${version}";

Can we move it to ``pname``?
