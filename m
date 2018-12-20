From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Thu, 20 Dec 2018 20:24:09 +0000
Message-ID: <52580.rc243406393@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.ea70d67235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243406393
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ flake8 click pyyaml six ];
> +
> +  # Tests not included in PyPI package
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Click command line utilities";
> +    homepage = https://github.com/hjacobs/clickclick/;

```suggestion
    homepage = https://github.com/hjacobs/python-clickclick;
```
That wasn't the correct url.
