From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 08:04:21 +0000
Message-ID: <447604.rc2393774794@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2393774794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251001080421.NAc50SDy3oo6KJ-FqZV6LVAbLM1LANUVsxLvoFsYDFo@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +let
> +  glideVersion = "0.1.50a";
> +  glideRevision = "f6e73484aff9";
> +  firefoxVersion = "144.0b6";
> +
> +  firefoxSrc = fetchurl {
> +    url = "mirror://mozilla/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.xz";
> +    sha512 = "sha512-sOg5hRPbfeHxZBK+26UZs9MHAiwOrcHBFPOtJHrDaMAnvZaPmKOMQQdsHm4GyW7DghIw1HD0+ATlH/Ce3oSmGA==";

```suggestion
    hash = "sha512-sOg5hRPbfeHxZBK+26UZs9MHAiwOrcHBFPOtJHrDaMAnvZaPmKOMQQdsHm4GyW7DghIw1HD0+ATlH/Ce3oSmGA==";
```
