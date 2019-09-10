From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Tue, 10 Sep 2019 14:46:00 +0000
Message-ID: <68418.rc322786903@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc322758572@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc322758572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r322786903
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,15 +11,16 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "A circuit-level SOCKS client/server that can be used to provide convenient and secure network connectivity.";
>      homepage    = "https://www.inet.no/dante/";
>      maintainers = [ maintainers.arobyn ];
>      license     = licenses.bsdOriginal;
> -    platforms   = platforms.linux;
> +    platforms   = platforms.all;

My bad :)
