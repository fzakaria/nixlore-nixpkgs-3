From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thinkfan: 0.9.3 -> 1.0.2 (replaces #55895)
Date: Tue, 24 Sep 2019 23:15:08 +0000
Message-ID: <69375.rc327872611@nixpkgs.nixlore.dev>
In-Reply-To: <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
References: <69375@nixpkgs.nixlore.dev> <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69375#discussion_r327872611
X-GitHub-Login: peterhoeg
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

please also add a description - left that out earlier, sorry
