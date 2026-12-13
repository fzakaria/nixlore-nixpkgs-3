From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:51:20 +0000
Message-ID: <600199.rc4906423398@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906423398
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213215120.1jHL2nUnSx9y7_JnM7B7trzTpKs5g-76mfM76LxpZ3k@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "dedalus" ];
> +
> +  meta = {
> +    description = "A flexible framework for solving PDEs with modern spectral methods";
> +    longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";

Maybe consider wrapping this description. 262 cols is really long.
