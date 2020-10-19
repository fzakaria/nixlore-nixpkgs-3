From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 19 Oct 2020 14:59:28 +0000
Message-ID: <85810.rc507823487@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r511858554@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r511858554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r507823487
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "crytic_compile" ];
> +
> +  meta = with lib; {
> +    description = "Abstraction layer for smart contract build systems";
> +    homepage = "https://github.com/crytic/crytic-compile";

New-ish standard is to add a changelog to metadata if it has one.

``changelog = "https://...";``
