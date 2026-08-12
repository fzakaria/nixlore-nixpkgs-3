From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Wed, 12 Aug 2026 02:20:51 +0000
Message-ID: <421765.rc3763141163@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3763141163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260812022051.N36SPivn4tMWoMH260BIhLnXVZSY-X-VSoI_uhnsZoY@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-NOoxgOCng6fTaRP+oTS4aoQlHES8ZwD8iKYJ3CS1waQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  build-system = [
> +    cmake
> +    gfortran

Non-Python stuff belongs in nativeBuildInputs.
