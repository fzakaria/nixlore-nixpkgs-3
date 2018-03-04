From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 15:18:44 +0000
Message-ID: <36289.rc172052329@nixpkgs.nixlore.dev>
In-Reply-To: <36289.rc172050515@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev> <36289.rc172050515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#discussion_r172052329
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
> @@ -1,25 +1,32 @@
> -{ stdenv, fetchurl, fetchgit, openssl, zlib, pcre, libxml2, libxslt, gd, geoip
> -, perl }:
> +{ stdenv, fetchurl, fetchgit, openssl, zlib, pcre, postgresql, libxml2, libxslt,
> +gd, geoip, perl }:
>  
>  assert stdenv.isLinux;

Thanks for review. Removed.
