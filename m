From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] pythonPackages.pysonos: init at 0.0.11
Date: Thu, 02 May 2019 22:16:20 +0000
Message-ID: <60366.rc280615398@nixpkgs.nixlore.dev>
In-Reply-To: <60366.patch.6a81ece86f62@nixpkgs.nixlore.dev>
References: <60366@nixpkgs.nixlore.dev> <60366.patch.6a81ece86f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60366#discussion_r280615398
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, xmltodict
> +, requests
> +, ifaddr
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysonos";
> +  version = "0.0.11";

0.0.12 is out, please upgrade.
