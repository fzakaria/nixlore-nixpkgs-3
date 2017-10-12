From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: 1.0.3 -> 1.2
Date: Thu, 12 Oct 2017 03:29:04 +0000
Message-ID: <30296.rc144187170@nixpkgs.nixlore.dev>
In-Reply-To: <30296.patch.6fb198321207@nixpkgs.nixlore.dev>
References: <30296@nixpkgs.nixlore.dev> <30296.patch.6fb198321207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30296#discussion_r144187170
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kdeconnect/default.nix b/pkgs/applications/misc/kdeconnect/default.nix
> @@ -16,11 +16,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "kdeconnect-${version}";
> -  version = "1.0.3";
> +  version = "1.2";
>  
>    src = fetchurl {
>      url = "http://download.kde.org/stable/kdeconnect/${version}/src/kdeconnect-kde-${version}.tar.xz";

Please use ```url = "mirror://kde/stable...``` instead.
