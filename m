From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 16:51:08 +0000
Message-ID: <35451.rc170658699@nixpkgs.nixlore.dev>
In-Reply-To: <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170658699
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -1,5 +1,6 @@
>  { fetchurl, stdenv, lib
>  , buildPlatform, hostPlatform
> +, androidMinimal ? stdenv.hostPlatform.useAndroidPrebuilt

Nothing android specific about it, maybe give it a better name?
