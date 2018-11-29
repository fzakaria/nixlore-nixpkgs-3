From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Thu, 29 Nov 2018 17:57:55 +0000
Message-ID: <50957.rc237595005@nixpkgs.nixlore.dev>
In-Reply-To: <50957.rc237594075@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev> <50957.rc237594075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r237595005
X-GitHub-Login: asymmetric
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

That's what it's called [on PyPi](https://pypi.org/project/slither-analyzer/), but maybe it's only cause there's already a [`slither`](https://pypi.org/project/slither/) there.

Do you think just `slither` would make more sense?
