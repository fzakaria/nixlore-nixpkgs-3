From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Wed, 12 Aug 2026 02:20:22 +0000
Message-ID: <421765.rc3763139442@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3763139442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260812022022.zJz32CUhM6D_O5eMkh2LUgLe_VK0-I1lBD7UwQePhO8@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  scipy,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "slycot";
> +  version = "0.7.0";
> +  disabled = pythonOlder "3.10";

```suggestion
```
No older version exists in Nixpkgs.
