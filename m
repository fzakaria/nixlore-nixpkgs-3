From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-square: 18-02-16 -> 18.08.17
Date: Mon, 20 Aug 2018 17:09:54 +0000
Message-ID: <45390.rc211338267@nixpkgs.nixlore.dev>
In-Reply-To: <45390.patch.8a7dfa63db95@nixpkgs.nixlore.dev>
References: <45390@nixpkgs.nixlore.dev> <45390.patch.8a7dfa63db95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45390#discussion_r211338267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/numix-icon-theme-square/default.nix b/pkgs/data/icons/numix-icon-theme-square/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      description = "Numix icon theme (square version)";
>      homepage = https://numixproject.org;
>      license = licenses.gpl3;
> -    platforms = platforms.linux; # Maybe other non-darwin Unix
> +    platforms = platforms.all;

I think this was linux because of the checksum.
