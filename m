From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: fetch source from gitlab
Date: Sat, 07 Mar 2020 18:40:41 +0000
Message-ID: <81998.rc389302982@nixpkgs.nixlore.dev>
In-Reply-To: <81998.patch.805e06805997@nixpkgs.nixlore.dev>
References: <81998@nixpkgs.nixlore.dev> <81998.patch.805e06805997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81998#discussion_r389302982
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eigen/default.nix b/pkgs/development/libraries/eigen/default.nix
> @@ -22,7 +20,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
>      license = licenses.lgpl3Plus;
> -    homepage = http://eigen.tuxfamily.org ;
> +    homepage = https://eigen.tuxfamily.org;

```suggestion
    homepage = "https://eigen.tuxfamily.org";
```
