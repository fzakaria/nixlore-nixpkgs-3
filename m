From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electrum-LTC: init at 2.6.4.2
Date: Sat, 06 May 2017 10:20:34 +0000
Message-ID: <25544.rc115117684@nixpkgs.nixlore.dev>
In-Reply-To: <25544.rc115115716@nixpkgs.nixlore.dev>
References: <25544@nixpkgs.nixlore.dev> <25544.rc115115716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25544#discussion_r115117684
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-ltc/default.nix b/pkgs/applications/misc/electrum-ltc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, python2Packages
> +}:
> +
> +python2Packages.buildPythonApplication rec {
> +  name = "electrum-ltc-${version}";
> +  version = "2.6.4.2";
> +
> +  src = fetchurl {

It's [not on PyPi](https://pypi.python.org/pypi?%3Aaction=search&term=Electrum-ltc&submit=search) though.
