From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:56:33 +0000
Message-ID: <84004.rc402024036@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402024036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, guile, texinfo, pkgconfig }:
> +
> +assert stdenv ? cc && stdenv.cc.isGNU;
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-json";
> +  version = "0.3.0";
> +  name = "${pname}-${version}";

unneeded
```suggestion
```
