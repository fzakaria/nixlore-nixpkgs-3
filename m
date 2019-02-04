From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Mon, 04 Feb 2019 09:35:42 +0000
Message-ID: <55171.rc253395550@nixpkgs.nixlore.dev>
In-Reply-To: <55171.patch.63878ce00554@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev> <55171.patch.63878ce00554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#discussion_r253395550
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,26 +1,39 @@
> [...]
> +        url = https://bitbucket.org/shlomif/shlomif-cmake-modules/raw/default/shlomif-cmake-modules/Shlomif_Common.cmake;
> +        sha256 = "62f188a9f1b7ab0e757eb0bc6540d9c0026d75edc7acc1c3cdf7438871d0a94f";
> +      };
> +    };
> +in
>  stdenv.mkDerivation {
> -  name = "fortune-mod-1.99.1";
> +  name = "fortune-mod-2.6.2";

```suggestion
  name = "fortune-mod-${version}";
```
