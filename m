From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thinkfan: 0.9.3 -> 1.0.2 (replaces #55895)
Date: Wed, 25 Sep 2019 07:00:48 +0000
Message-ID: <69375.rc327959691@nixpkgs.nixlore.dev>
In-Reply-To: <69375.rc327872611@nixpkgs.nixlore.dev>
References: <69375@nixpkgs.nixlore.dev> <69375.rc327872611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69375#discussion_r327959691
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
> @@ -25,10 +30,10 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  meta = {
> -    license = stdenv.lib.licenses.gpl3;
> -    homepage = http://thinkfan.sourceforge.net/;
> -    maintainers = with stdenv.lib.maintainers; [ domenkozar ];
> -    platforms = stdenv.lib.platforms.linux;
> +  meta = with stdenv.lib; {

done :-)
