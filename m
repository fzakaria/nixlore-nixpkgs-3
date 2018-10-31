From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Wed, 31 Oct 2018 16:14:40 +0000
Message-ID: <47988.rc229765227@nixpkgs.nixlore.dev>
In-Reply-To: <47988.patch.da554dc791a2@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev> <47988.patch.da554dc791a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#discussion_r229765227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "fastpbkdf2";
> +  version = "0.2";
> +  src = fetchFromGitHub {
> +    owner  = "Ayrx";
> +    repo   = "python-fastpbkdf2";
> +    rev    = "5c4ff9064c78770519db7e28c61a08eb926fecec";

```suggestion
    rev    = "v${version}";
```
