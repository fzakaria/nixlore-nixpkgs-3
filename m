From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tableaudocumentapi: init at 0.6
Date: Wed, 30 Jan 2019 22:51:24 +0000
Message-ID: <54956.rc252471459@nixpkgs.nixlore.dev>
In-Reply-To: <54956.patch.bd1a7dfa92e0@nixpkgs.nixlore.dev>
References: <54956@nixpkgs.nixlore.dev> <54956.patch.bd1a7dfa92e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54956#discussion_r252471459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tableaudocumentapi/default.nix b/pkgs/development/python-modules/tableaudocumentapi/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "fc6d44b62cf6ea29916c073686e2f9f35c9902eccd57b8493f8d44a59a2f60d9";
> +  };
> +
> +  # tests not inclued with release
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A Python module for working with Tableau files.";

```suggestion
    description = "A Python module for working with Tableau files";
```
See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
