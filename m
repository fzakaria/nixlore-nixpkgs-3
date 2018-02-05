From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Mon, 05 Feb 2018 06:32:49 +0000
Message-ID: <34546.rc165890370@nixpkgs.nixlore.dev>
In-Reply-To: <34546.patch.197d9a8d901e@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.patch.197d9a8d901e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165890370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/granite/default.nix b/pkgs/development/libraries/granite/default.nix
> @@ -1,22 +1,41 @@
> [...]
> +    "-DINTROSPECTION_GIRDIR=share/gir-1.0/"
> +    "-DINTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
> +  ];
> +
> +  nativeBuildInputs = [
> +    vala
> +    pkgconfig
> +    cmake

Ninja here as well.
