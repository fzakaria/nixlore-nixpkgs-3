From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 17:40:31 +0000
Message-ID: <78779.rc373094358@nixpkgs.nixlore.dev>
In-Reply-To: <78779.r351010579@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.r351010579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373094358
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
> @@ -8,11 +8,11 @@
>  
>  buildPythonPackage rec {
>    pname = "sympy";
> -  version = "1.5"; # Upgrades may break sage. Please test or ping @timokau.
> +  version = "1.5.1"; # Upgrades may break sage. Please test or ping @timokau.

Please rebase on current master.
