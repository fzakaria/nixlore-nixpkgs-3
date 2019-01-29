From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shodan: init at 1.10.4
Date: Tue, 29 Jan 2019 08:03:28 +0000
Message-ID: <54871.rc251724733@nixpkgs.nixlore.dev>
In-Reply-To: <54871.patch.935296f56897@nixpkgs.nixlore.dev>
References: <54871@nixpkgs.nixlore.dev> <54871.patch.935296f56897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54871#discussion_r251724733
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shodan/default.nix b/pkgs/development/python-modules/shodan/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, click-plugins
> +, colorama
> +, requests
> +, XlsxWriter
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "shodan";

```suggestion
  pname = "shodan";
```
