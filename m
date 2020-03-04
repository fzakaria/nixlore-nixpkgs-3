From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tixati: 2.67 -> 2.68
Date: Wed, 04 Mar 2020 21:03:05 +0000
Message-ID: <81639.rc387932565@nixpkgs.nixlore.dev>
In-Reply-To: <81639.patch.16caa1e6aaa9@nixpkgs.nixlore.dev>
References: <81639@nixpkgs.nixlore.dev> <81639.patch.16caa1e6aaa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81639#discussion_r387932565
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tixati/default.nix b/pkgs/applications/networking/p2p/tixati/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Torrent client";
> -    homepage = http://www.tixati.com;
> +    homepage = "http://www.tixati.com";

It's not a false memory! It used to do that for src URLs but the feature got lost at some point!
