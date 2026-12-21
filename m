From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.dolmen: 0.10 -> 0.11, alt-ergo: 2.6.5 -> 2.7.0pre3, colibri2: 0.6 -> 0.7.1, why3find: 1.3.1 -> 1.4.0
Date: Mon, 21 Dec 2026 16:40:06 +0000
Message-ID: <603639.rc5004625511@nixpkgs.nixlore.dev>
In-Reply-To: <603639.patch.c2006c167eab@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev> <603639.patch.c2006c167eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639#discussion_r5004625511
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-ergo/package.nix b/pkgs/by-name/al/alt-ergo/package.nix
> @@ -1,64 +1,70 @@
> [...]
> -    hash = "sha256-iAmjBUOsalJlifcZjZ9IWDaRkJae/OszDmnkPEr1Lps=";
> +  src = fetchFromGitHub {
> +    owner = "OCamlPro";
> +    repo = "alt-ergo";
> +    rev = "b397333e74443d2779fb3ba28c54407f73e128be";
> +    hash = "sha256-pdTi1fLfach+U/768j2d3wMs9GbDYWyMIvEBgkTsU0k=";
>    };
> +

Note that 2.7.0 is out.
