From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libp11: 0.2.7 -> 0.4.4
Date: Sat, 18 Mar 2017 18:41:43 +0000
Message-ID: <23802.rc106788075@nixpkgs.nixlore.dev>
In-Reply-To: <23802.rc106788041@nixpkgs.nixlore.dev>
References: <23802@nixpkgs.nixlore.dev> <23802.rc106788041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23802#discussion_r106788075
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libp11/default.nix b/pkgs/development/libraries/libp11/default.nix
> @@ -1,21 +1,25 @@
> [...]
>    nativeBuildInputs = [ autoreconfHook pkgconfig libtool ];
>    buildInputs = [ openssl ];
>  
> -  meta = {
> -    homepage = http://www.opensc-project.org/libp11/;
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/OpenSC/libp11;
>      license = "LGPL";

woops :)
