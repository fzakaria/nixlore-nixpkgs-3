From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: init at 0.1.0
Date: Sat, 30 Dec 2017 23:57:07 +0000
Message-ID: <33174.rc159131455@nixpkgs.nixlore.dev>
In-Reply-To: <33174.rc159083763@nixpkgs.nixlore.dev>
References: <33174@nixpkgs.nixlore.dev> <33174.rc159083763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33174#discussion_r159131455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, ninja, meson, pkgconfig, gcc7, nixUnstable, isPy3k }:
> +
> +assert isPy3k;
> +
> +stdenv.mkDerivation rec {

https://github.com/NixOS/nixpkgs/commit/b81de99c03784cc4e8f93932b948693e5bf204df
