From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Wed, 18 Sep 2019 11:00:57 +0000
Message-ID: <68952.rc325610772@nixpkgs.nixlore.dev>
In-Reply-To: <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev> <68952.patch.2ffb08550f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#discussion_r325610772
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faudio/default.nix b/pkgs/development/libraries/faudio/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, cmake, SDL2}:
> +
> +#TODO: tests
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
