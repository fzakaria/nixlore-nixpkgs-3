From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Wed, 24 Apr 2019 03:57:11 +0000
Message-ID: <60100.rc277947535@nixpkgs.nixlore.dev>
In-Reply-To: <60100.patch.bccb6aeac53d@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev> <60100.patch.bccb6aeac53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#discussion_r277947535
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, ninja
> +, libX11
> +, mesa
> +, wayland
> +}:
> +
> +let
> +  eglexternalplatform = stdenv.mkDerivation {

Totally fine with keeping this private like this.
