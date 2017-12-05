From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Tue, 05 Dec 2017 23:56:43 +0000
Message-ID: <32365.rc155112180@nixpkgs.nixlore.dev>
In-Reply-To: <32365.rc155111346@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev> <32365.rc155111346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#discussion_r155112180
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/taxes/aangifte-2006/default.nix b/pkgs/applications/taxes/aangifte-2006/default.nix
> @@ -5,15 +5,15 @@ stdenv.mkDerivation {
>    builder = ./builder.sh;
>  
>    src = fetchurl {
> -    url = http://download.belastingdienst.nl/belastingdienst/apps/linux/ib2006_linux.tar.gz;
> +    homepage = http://download.belastingdienst.nl/belastingdienst/apps/linux/ib2006_linux.tar.gz;

Oh, aangifte-* were the only not done fully manually and they got wrong without me noticing :-/
