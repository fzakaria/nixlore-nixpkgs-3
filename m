From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 07:00:41 +0000
Message-ID: <73151.rc347757375@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748981@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347757375
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -4,7 +4,7 @@ let
>    self = with self; {
>      buildPecl = import ../build-support/build-pecl.nix {
>        inherit php;
> -      inherit (pkgs) stdenv autoreconfHook fetchurl re2c;
> +      inherit (pkgs) stdenv autoreconfHook fetchurl file re2c;

Аrgument 'file' need on function build-pecl.
