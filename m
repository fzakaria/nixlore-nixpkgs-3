From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-sct: 20160529 -> 20180605
Date: Sat, 13 Oct 2018 10:11:21 +0000
Message-ID: <48309.rc224955915@nixpkgs.nixlore.dev>
In-Reply-To: <48309.rc224954010@nixpkgs.nixlore.dev>
References: <48309@nixpkgs.nixlore.dev> <48309.rc224954010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48309#discussion_r224955915
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/go-sct/default.nix b/pkgs/tools/X11/go-sct/default.nix
> @@ -20,7 +21,7 @@ buildGoPackage rec {
>    meta = with stdenv.lib; {
>      description = "Color temperature setting library and CLI that operates in a similar way to f.lux and Redshift";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ cstrahan ];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ rvolosatovs cstrahan ];
> +    platforms = platforms.linux ++ platforms.windows;

You can install Nix to Cygwin. It didn't work very well the last time I tried, though :-(
