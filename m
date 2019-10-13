From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rename z77z into maggesi
Date: Sun, 13 Oct 2019 16:33:06 +0000
Message-ID: <70641.rc334285215@nixpkgs.nixlore.dev>
In-Reply-To: <70641.patch.b23ce210ecc4@nixpkgs.nixlore.dev>
References: <70641@nixpkgs.nixlore.dev> <70641.patch.b23ce210ecc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70641#discussion_r334285215
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
> @@ -19,7 +19,7 @@ buildDunePackage rec {
>      description = "OCaml bindings for libssl ";
>      license = "LGPL+link exception";
>      maintainers = [
> -      lib.maintainers.z77z
> +      stdenv.lib.maintainers.maggesi

```suggestion
      lib.maintainers.maggesi
```
