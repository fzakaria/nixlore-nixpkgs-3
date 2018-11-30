From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Fri, 30 Nov 2018 02:41:09 +0000
Message-ID: <50957.rc237729956@nixpkgs.nixlore.dev>
In-Reply-To: <50957.rc237594075@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev> <50957.rc237594075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r237729956
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither/default.nix b/pkgs/development/python-modules/slither/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  prettytable,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "slither-analyzer";

In that case I think the drv name should stay as it is, and the attribute name should also be `slither-analyzer`.
Upstream should possibly change their name to that proper.
