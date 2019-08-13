From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 13 Aug 2019 02:15:51 +0000
Message-ID: <66534.rc313197694@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313111375@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313197694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +with python3Packages; buildPythonPackage rec {
> +  pname = "rivalcfg";
> +  version = "3.6.0";
> +
> +  meta = with stdenv.lib; {
> +    description = "Small CLI utility program that allows you to configure SteelSeries Rival gaming mice";
> +    license     = licenses.wtfpl;

maintainer is someone with some working knowledge of a package, and some amount of care
