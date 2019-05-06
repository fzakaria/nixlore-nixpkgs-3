From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Mon, 06 May 2019 16:35:24 +0000
Message-ID: <59657.rc281261071@nixpkgs.nixlore.dev>
In-Reply-To: <59657.patch.b78f68944482@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.patch.b78f68944482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281261071
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgen/default.nix b/pkgs/development/python-modules/cgen/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    description = "C/C++ source generation from an AST";
> +    homepage = http://documen.tician.de/cgen/;

`https`
