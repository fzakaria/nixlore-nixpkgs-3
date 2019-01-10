From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xml2rfc: fix build
Date: Thu, 10 Jan 2019 01:47:04 +0000
Message-ID: <53724.rc246613130@nixpkgs.nixlore.dev>
In-Reply-To: <53724.patch.5c38f8cf10da@nixpkgs.nixlore.dev>
References: <53724@nixpkgs.nixlore.dev> <53724.patch.5c38f8cf10da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53724#discussion_r246613130
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-i18n-address/default.nix b/pkgs/development/python-modules/google-i18n-address/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  checkInputs = [ pytest pytestcov mock ];
> +
> +  meta = with lib; {
> +    description = "Google's i18n address data packaged for Python.";

```suggestion
    description = "Google's i18n address data packaged for Python";
```
