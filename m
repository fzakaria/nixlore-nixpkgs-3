From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 22 Oct 2020 14:15:13 +0000
Message-ID: <85810.rc510197352@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r510197352
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm/default.nix b/pkgs/development/python-modules/wasm/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "wasm";
> +  version = "1.2";
> +
> +  propagatedBuildInputs = [ setuptools ];

```suggestion
```
See above comments, ``setuptools`` is probably redundant.
