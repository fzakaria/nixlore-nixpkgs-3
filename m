From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tengine: init init at v2.2.2
Date: Mon, 06 Aug 2018 06:16:08 +0000
Message-ID: <44146.rc207782628@nixpkgs.nixlore.dev>
In-Reply-To: <44146.rc207749510@nixpkgs.nixlore.dev>
References: <44146@nixpkgs.nixlore.dev> <44146.rc207749510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44146#discussion_r207782628
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
> @@ -0,0 +1,82 @@
> +{ stdenv, fetchurl, openssl, zlib, pcre, libxml2, libxslt
> +, gd, geoip
> +, withDebug ? false
> +, withMail ? false
> +, withIPv6 ? false

Ok, fixed.
