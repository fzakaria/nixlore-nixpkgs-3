From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Fri, 25 Dec 2026 22:35:26 +0000
Message-ID: <605591.rc5057468977@nixpkgs.nixlore.dev>
In-Reply-To: <605591.patch.84d205e3dd21@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev> <605591.patch.84d205e3dd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#discussion_r5057468977
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225223526.vLXJtCFl2qroni0ldpCpdska-H5InzFv-S-Hjs7jQ9E@z>

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
> @@ -27,17 +26,16 @@ let
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "arcanist";
> -  version = "0-unstable-2026-07-19";
> +  version = "2026.27";
>  
>    # The phorgeit fork is the maintained continuation of the upstream
>    # (archived) phacility/arcanist.

```suggestion
  
```
