From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Tue, 12 Feb 2019 18:46:48 +0000
Message-ID: <55658.rc256094486@nixpkgs.nixlore.dev>
In-Reply-To: <55658.patch.22069991d04a@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.patch.22069991d04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256094486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx/default.nix b/pkgs/development/python-modules/aiolifx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cf53c9faea6eee25a466e73eef1753b82a75c7497648149c19c15342df2678f2";
> +  };
> +
> +  // tests are not implemented :
> +  // nix_run_setup: error: unrecognized arguments: test

```suggestion
```
