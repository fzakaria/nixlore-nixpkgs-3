From: "ScarletHg" <ScarletHg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get_iplayer: 2.99 -> 3.24
Date: Tue, 31 Dec 2019 17:13:31 +0000
Message-ID: <76650.rc362250512@nixpkgs.nixlore.dev>
In-Reply-To: <76650.rc361867448@nixpkgs.nixlore.dev>
References: <76650@nixpkgs.nixlore.dev> <76650.rc361867448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76650#discussion_r362250512
X-GitHub-Login: ScarletHg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
> @@ -4,18 +4,18 @@ with stdenv.lib;
> [...]
> -    sha256 = "085bgwkjnaqp96gvd2s8qmkw69rz91si1sgzqdqbplkzj9bk2qii";
> +    sha256 = "0yd84ncb6cjrk4v4kz3zrddkl7iwkm3zlfbjyswd9hanp8fvd4q3";
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ perl ];
> -  propagatedBuildInputs = with perlPackages; [HTMLParser HTTPCookies LWP XMLLibXML XMLSimple];
> +  propagatedBuildInputs = with perlPackages; [HTMLParser HTTPCookies LWP LWPProtocolHttps XMLLibXML XMLSimple];

Done. :+1:
