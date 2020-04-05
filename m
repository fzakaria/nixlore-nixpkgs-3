From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimg: 2.8.4 -> 2.9.0
Date: Sun, 05 Apr 2020 00:13:08 +0000
Message-ID: <84275.rc403590296@nixpkgs.nixlore.dev>
In-Reply-To: <84275.patch.b818fb185a5a@nixpkgs.nixlore.dev>
References: <84275@nixpkgs.nixlore.dev> <84275.patch.b818fb185a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84275#discussion_r403590296
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cimg/default.nix b/pkgs/development/libraries/cimg/default.nix
> @@ -1,16 +1,17 @@
> -{ stdenv, fetchurl, unzip }:
> +{ stdenv, fetchFromGitHub }:
>  
> +with stdenv.lib;

this line is unnecessary
```suggestion
```
