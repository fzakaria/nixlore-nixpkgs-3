From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.chevron: init at 0.13.1
Date: Sun, 07 Apr 2019 04:25:16 +0000
Message-ID: <59088.rc272817186@nixpkgs.nixlore.dev>
In-Reply-To: <59088.patch.7033cf04ddda@nixpkgs.nixlore.dev>
References: <59088@nixpkgs.nixlore.dev> <59088.patch.7033cf04ddda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59088#discussion_r272817186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "f95054a8b303268ebf3efd6bdfc8c1b428d3fc92327913b4e236d062ec61c989";
> +  };
> +
> +    meta = with lib; {
> +    homepage = https://github.com/awslabs/aws-serverlessrepo-python;
> +    description = "A python implementation of the mustache templating language.";

```suggestion
    description = "A python implementation of the mustache templating language.";
```

`meta.description` shouldn't have  a period at the end.

> https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
