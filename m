From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Fri, 14 Jun 2019 01:17:37 +0000
Message-ID: <63092.rc293631092@nixpkgs.nixlore.dev>
In-Reply-To: <63092.r249673428@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.r249673428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r293631092
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validate_email/default.nix b/pkgs/development/python-modules/validate_email/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "validate_email";
> +  version = "1.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1bxffaf5yz2cph8ki55vdvdypbwkvn2xr1firlcy62vqbzf1jivq";
> +  };
> +

```suggestion
  # No Tests
  doCheck = false;
```
