From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelasio: init at unstable-2018-08-13
Date: Wed, 31 Jul 2019 06:33:04 +0000
Message-ID: <63273.rc309057224@nixpkgs.nixlore.dev>
In-Reply-To: <63273.patch.6039ccef9efd@nixpkgs.nixlore.dev>
References: <63273@nixpkgs.nixlore.dev> <63273.patch.6039ccef9efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63273#discussion_r309057224
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gelasio/default.nix b/pkgs/data/fonts/gelasio/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub }:
> +
> +let
> +  version = "2018-08-12";
> +in fetchFromGitHub {
> +  name = "gelasio-${version}";
> +  owner  = "SorkinType";

please don't align the `=` like this. It's not maintained in the nixpkgs tree.
