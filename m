From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcello: 0.9.2 -> 2.1.0
Date: Thu, 07 May 2020 18:56:05 +0000
Message-ID: <87204.rc421723789@nixpkgs.nixlore.dev>
In-Reply-To: <87204.patch.702b855fd139@nixpkgs.nixlore.dev>
References: <87204@nixpkgs.nixlore.dev> <87204.patch.702b855fd139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87204#discussion_r421723789
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcello/default.nix b/pkgs/development/libraries/libcello/default.nix
> @@ -1,17 +1,21 @@
> -{stdenv, fetchurl}:
> +{ stdenv, fetchurl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libcello-0.9.2";
> +  name = "libcello-${version}";

```suggestion
  pname = "libcello";
```
