From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.simanneal: init at 0.4.1
Date: Sat, 23 Sep 2017 03:05:43 +0000
Message-ID: <29691.rc140624420@nixpkgs.nixlore.dev>
In-Reply-To: <29691.patch.dd9959295205@nixpkgs.nixlore.dev>
References: <29691@nixpkgs.nixlore.dev> <29691.patch.dd9959295205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29691#discussion_r140624420
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simanneal/default.nix b/pkgs/development/python-modules/simanneal/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  name = "simanneal-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/s/simanneal/${name}.tar.gz";
> +    sha256 = "1ib1hv2adq6x25z13nb4s1asci6dqarpyhpdq144y2rqqff2m01x";
> +  };
> +
> +  meta = {

A maintainer must be set, did you want to maintain this package?
