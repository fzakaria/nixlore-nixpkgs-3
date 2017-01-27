From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 14:36:12 +0000
Message-ID: <22179.rc98213175@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98061227@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98061227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98213175
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4697,6 +4697,25 @@ in {
>      };
>    };
>  
> +  nginx-config-formatter = stdenv.mkDerivation rec {
> +    version = "2016-06-16";
> +    name = "nginx-config-formatter-${version}";
> +
> +    src = pkgs.fetchgit {

Done.
