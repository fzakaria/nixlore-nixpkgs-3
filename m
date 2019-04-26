From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 10:41:04 +0000
Message-ID: <60228.rc278896660@nixpkgs.nixlore.dev>
In-Reply-To: <60228.patch.d76c8d915072@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.patch.d76c8d915072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r278896660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnooper/default.nix b/pkgs/development/python-modules/pysnooper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, six
> +, future
> +, decorator
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.0.21";
> +  pname = "PySnooper";

```suggestion
  pname = "pysnooper";
```
You'll have to specify it again within `fetchPypi`.
