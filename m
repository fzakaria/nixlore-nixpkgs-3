From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.17.1 -> 0.20.1
Date: Wed, 19 Jun 2019 08:50:58 +0000
Message-ID: <58343.rc295187992@nixpkgs.nixlore.dev>
In-Reply-To: <58343.patch.75497922a3e0@nixpkgs.nixlore.dev>
References: <58343@nixpkgs.nixlore.dev> <58343.patch.75497922a3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58343#discussion_r295187992
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,13 @@ let
> [...]
> +    version = "0.19.0";
>  
>      src = fetchFromGitHub {
>          owner = "hexpm";
>          repo = "hex";
>          rev = "v${version}";
> -        sha256 = "1s4asar1mcavzj3w37jcz243ka0z5jm0r42yws3h4aagawxxg02z";
> +        sha256 = "0flzn0khs9vvphygghhcb2l67v1b4ya9zrjdm5sfznfp7n9g2pvb";

`sha256 = "0yxw7r31kk45b1nk48pajwwv9zl746kc9pwqfb73za8b1g8bgxd3";`
