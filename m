From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electrum-LTC: init at 2.6.4.2
Date: Sat, 06 May 2017 08:22:13 +0000
Message-ID: <25544.rc115115716@nixpkgs.nixlore.dev>
In-Reply-To: <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
References: <25544@nixpkgs.nixlore.dev> <25544.patch.fe792c46d09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25544#discussion_r115115716
X-GitHub-Login: FRidh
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

fetchPypi
