From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hiawatha: Init at 10.5
Date: Tue, 21 Feb 2017 23:52:56 +0000
Message-ID: <23060.rc102350500@nixpkgs.nixlore.dev>
In-Reply-To: <23060.patch.d46d87ea483a@nixpkgs.nixlore.dev>
References: <23060@nixpkgs.nixlore.dev> <23060.patch.d46d87ea483a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23060#discussion_r102350500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -1,42 +1,40 @@
>  { stdenv, fetchurl, cmake,
> -  pkgs, libxslt, zlib, libxml2,
> -enableSSL ? false,

Is enabling tls by default not reasonable for a webserver?
