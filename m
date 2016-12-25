From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 08:42:58 +0000
Message-ID: <21398.rc93825543@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.f66bef78d49f@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.f66bef78d49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r93825543
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31763,6 +31763,128 @@ EOF
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/r/${pname}/${name}.tar.gz";
> +      sha256 = "0k19knydh0fzd7w12lfy18arl1ndwa0zln33vsb37yv1iw9w06x9";
> +    };
> +    meta = {
> +      description = "Use requests to talk HTTP via a UNIX domain socket";
> +      homepage    = "https://github.com/msabramo/requests-unixsocket";
> +      license     = licenses.apache;

licenses.asl20
