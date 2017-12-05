From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Tue, 05 Dec 2017 23:52:44 +0000
Message-ID: <32365.rc155111570@nixpkgs.nixlore.dev>
In-Reply-To: <32365.r81376850@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev> <32365.r81376850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#discussion_r155111570
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/taxes/aangifte-2013-wa/default.nix b/pkgs/applications/taxes/aangifte-2013-wa/default.nix
> @@ -4,7 +4,7 @@ stdenv.mkDerivation {
>    name = "aangifte2013-wa";
>  
>    src = fetchurl {
> -    url = http://download.belastingdienst.nl/belastingdienst/apps/linux/wa2013_linux.tar.gz;
> +    homepage = http://download.belastingdienst.nl/belastingdienst/apps/linux/wa2013_linux.tar.gz;

url / homepage confusion
