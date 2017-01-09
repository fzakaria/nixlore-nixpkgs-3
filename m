From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipfsapi: init at 0.4.0
Date: Mon, 09 Jan 2017 23:12:27 +0000
Message-ID: <21762.rc95268563@nixpkgs.nixlore.dev>
In-Reply-To: <21762.rc95112742@nixpkgs.nixlore.dev>
References: <21762@nixpkgs.nixlore.dev> <21762.rc95112742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21762#discussion_r95268563
X-GitHub-Login: mguentner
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

Sorry. Fixed :+1:
