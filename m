From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycoin: init at 0.90.20200322
Date: Mon, 27 Apr 2020 21:17:13 +0000
Message-ID: <85994.rc416155036@nixpkgs.nixlore.dev>
In-Reply-To: <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
References: <85994@nixpkgs.nixlore.dev> <85994.patch.059344c99f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85994#discussion_r416155036
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c8af579e86c118deb64d39e0d844d53a065cdd8227ddd632112e5667370b53a3";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];

```suggestion
  propagatedBuildInputs = [ setuptools ];
```
Could optionally condense to 1 line, fine with me either way.
