From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Mon, 21 Jan 2019 10:14:46 +0000
Message-ID: <54403.rc249390593@nixpkgs.nixlore.dev>
In-Reply-To: <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev> <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#discussion_r249390593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grandalf/default.nix b/pkgs/development/python-modules/grandalf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  # tests are not packaged as part of the source distribution
> +  # however setup.py requires these dependencies
> +  checkInputs = [ pytest pytestrunner ];
> +
> +  meta = with lib; {
> +    description = "Grandalf is a python package made for experimentations with graphs and drawing algorithms";

```suggestion
    description = "A python package made for experimentations with graphs and drawing algorithms";
```
See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
