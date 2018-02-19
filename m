From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Mon, 19 Feb 2018 00:09:04 +0000
Message-ID: <35151.rc168971830@nixpkgs.nixlore.dev>
In-Reply-To: <35151.patch.1cbccb95a7a0@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev> <35151.patch.1cbccb95a7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#discussion_r168971830
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -9,12 +9,12 @@ with stdenv.lib;
> [...]
> -  version = "1.4.3";
> +  version = "1.5.0";
>    namePrefix = "";
>  
>    src = fetchurl {
>      url = "http://virt-manager.org/download/sources/virt-manager/${name}.tar.gz";
> -    sha256 = "093azs8p4p7y4nf5j25xpsvdxww7gky1g0hs8mkcvmpxl2wjd0jj";
> +    sha512 = "b375927776b9132fbd9dacd8223b6c94b89c32d6812394ec7e18df7c66f7e6dec853885e85e2b4b4ffd283e8afe0dd2526bafeac4b55511a4a115ef5798f97da";

good point. changing  to sha256.
