From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:42:22 +0000
Message-ID: <66534.rc313118983@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313111375@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313118983
X-GitHub-Login: warmdarksea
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

Is the maintainer me? Should I add myself to the maintainers file?
