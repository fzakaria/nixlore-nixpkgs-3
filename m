From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Mon, 14 Oct 2019 02:24:40 +0000
Message-ID: <69584.rc334313093@nixpkgs.nixlore.dev>
In-Reply-To: <69584.patch.8d91afe67c6e@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev> <69584.patch.8d91afe67c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#discussion_r334313093
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -73,22 +73,22 @@ in stdenv.mkDerivation rec {
> [...]
>        meta.license = licenses.cc-by-sa-40;
>      };
> -    templates = mkLib version "templates" "1nva4ckq0l2lrah0l05355cawlwd7qfxcagcv32m8hcrn781455q" {
> +    templates = mkLib version "templates" "1bagb0b94cjh7zp9z0h23b60j45kwxbsbb7b2bdk98dmph8lmzbb" {
>        meta.license = licenses.cc-by-sa-40;
>      };
> -    packages3d = mkLib version "packages3d" "0xla9k1rnrs00fink90y9qz766iks5lyqwnf1h2i508djqhqm5zi" {
> +    packages3d = mkLib version "packages3d" "1xla9k1rnrs00fink90y9qz766iks5lyqwnf1h2i508djqhqm5zi" {

```suggestion
    packages3d = mkLib version "packages3d" "0h2qjj8vf33jz6jhqdz90c80h5i1ydgfqnns7rn0fqphlnscb45g" {
```
