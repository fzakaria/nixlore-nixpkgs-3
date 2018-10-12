From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: allow building on all platforms
Date: Fri, 12 Oct 2018 02:59:48 +0000
Message-ID: <48093.rc224659144@nixpkgs.nixlore.dev>
In-Reply-To: <48093.rc224574933@nixpkgs.nixlore.dev>
References: <48093@nixpkgs.nixlore.dev> <48093.rc224574933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48093#discussion_r224659144
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
> @@ -27,7 +27,6 @@ buildGoPackage rec {
>    meta = with stdenv.lib; {
>      homepage = https://cfssl.org/;
>      description = "Cloudflare's PKI and TLS toolkit";
> -    platforms = platforms.linux;

OK Done
