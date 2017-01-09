From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipfsapi: init at 0.4.0
Date: Mon, 09 Jan 2017 08:14:05 +0000
Message-ID: <21762.rc95112742@nixpkgs.nixlore.dev>
In-Reply-To: <21762.patch.a93416bffa4b@nixpkgs.nixlore.dev>
References: <21762@nixpkgs.nixlore.dev> <21762.patch.a93416bffa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21762#discussion_r95112742
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7719,6 +7719,25 @@ in {
> [...]
> +    };
> +
> +    buildInputs = with self; [ pkgs.pandoc ];
> +    propagatedBuildInputs = with self; [ six requests2 ];
> +
> +    meta = {
> +      description = "A python client library for the IPFS API";
> +      homepage = "https://pypi.python.org/pypi/ipfsapi";

license, maintainer?
