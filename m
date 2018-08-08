From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:26:38 +0000
Message-ID: <44657.rc208723569@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.7b920172dbd6@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.7b920172dbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208723569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-repeat/default.nix b/pkgs/development/python-modules/pytest-repeat/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "pytest plugin for repeating tests";

Capitalize: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
