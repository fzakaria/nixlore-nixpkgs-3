From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: pin to 12.x by default
Date: Sat, 11 Apr 2020 12:28:07 +0000
Message-ID: <79753.rc407058127@nixpkgs.nixlore.dev>
In-Reply-To: <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
References: <79753@nixpkgs.nixlore.dev> <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79753#discussion_r407058127
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
> @@ -8941,13 +8941,13 @@ let
>          sha512 = "bsTwuIg/BZZK/vreVTYYbSWoe2F+71P7K5QGEX+pT250DZbfU1MQ5prOKpPR+LL6uWKK3KMwMCAS74QB3Um1uw==";
>        };
>      };
> -    "caniuse-lite-1.0.30001025" = {
> +    "caniuse-lite-1.0.30001027" = {

Are these changes relevant here?
