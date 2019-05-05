From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 10:28:03 +0000
Message-ID: <56430.rc281014897@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992085@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281014897
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.guix;
> +
> +  guix-binary = pkgs.stdenv.mkDerivation rec

Yeah sure! I want to check out Guix - the UX of their commands seems really nice.

What made you switch?
