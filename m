From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Sun, 12 Apr 2020 17:44:36 +0000
Message-ID: <84973.rc407230455@nixpkgs.nixlore.dev>
In-Reply-To: <84973.patch.58ee17a508c6@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.patch.58ee17a508c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r407230455
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/globre/default.nix b/pkgs/development/python-modules/globre/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, pythonAtLeast
> +, buildPythonPackage
> +, fetchPypi
> +, nose
> +, coverage
> +}:
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

You shouldn't have to set `name` like this manually.
```suggestion
```
