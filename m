From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.18.2 -> 2.18.3 (fixes multiple CVE's)
Date: Fri, 10 Nov 2017 22:03:21 +0000
Message-ID: <31502.rc150347998@nixpkgs.nixlore.dev>
In-Reply-To: <31502.patch.3f2c244479c1@nixpkgs.nixlore.dev>
References: <31502@nixpkgs.nixlore.dev> <31502.patch.3f2c244479c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31502#discussion_r150347998
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.18.nix b/pkgs/development/libraries/webkitgtk/2.18.nix
> @@ -12,7 +12,7 @@ assert enableGeoLocation -> geoclue2 != null;
>  with stdenv.lib;
>  stdenv.mkDerivation rec {
>    name = "webkitgtk-${version}";
> -  version = "2.18.1";
> +  version = "2.18.3";

Please submit this against staging where version is 2.18.2 already.
