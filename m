From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2016-08-30 -> 2017-06-28
Date: Wed, 12 Jul 2017 15:51:03 +0000
Message-ID: <27333.rc126994531@nixpkgs.nixlore.dev>
In-Reply-To: <27333.patch.08ef46892c24@nixpkgs.nixlore.dev>
References: <27333@nixpkgs.nixlore.dev> <27333.patch.08ef46892c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27333#discussion_r126994531
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -2,18 +2,18 @@
>  
>  stdenv.mkDerivation rec {
>    name = "google-fonts-${version}";
> -  version = "2016-08-30";
> +  version = "2016-07-28";

Why is the date/version going backwards? Shouldn't it be like 2017-06-27 or something?
