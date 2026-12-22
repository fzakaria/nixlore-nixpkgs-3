From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: use finalAttrs
Date: Tue, 22 Dec 2026 22:25:58 +0000
Message-ID: <590995.rc5024783289@nixpkgs.nixlore.dev>
In-Reply-To: <590995.patch.f416b25688c6@nixpkgs.nixlore.dev>
References: <590995@nixpkgs.nixlore.dev> <590995.patch.f416b25688c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590995#discussion_r5024783289
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222222558.kYaS8e81jagIBh9NIF5JwVnD5_pz5Yk6LP53v8FdPRE@z>

> diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
> @@ -9,28 +9,28 @@
> [...]
> +        sc = fetchurl {
>            url = "https://www.xnview.com/img/app-xnsoft-360.webp";
>            hash = "sha256-wIzF/WOsPcrYFYC/kGZi6FSJFuErci5EMONjrx1VCdQ=";
>          };
>        }
>        ''
> -        magick $src -resize 512x512 $out
> +        magick $sc -resize 512x512 $out

why the rename?
