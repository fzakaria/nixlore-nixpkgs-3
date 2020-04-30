From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Thu, 30 Apr 2020 07:17:12 +0000
Message-ID: <85922.rc417803535@nixpkgs.nixlore.dev>
In-Reply-To: <85922.rc417712373@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.rc417712373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r417803535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -7,7 +7,7 @@
>  , lmdb
>  , lmdbxx
>  , tweeny
> -, mkDerivation
> +, wrapQtAppsHook

There's no need for that,I was confused between the effect of `libsForQt5.callPackage` and the fact `qt5` has it's own `mkDerivation`.
