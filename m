From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 17:08:28 +0000
Message-ID: <84793.rc406350498@nixpkgs.nixlore.dev>
In-Reply-To: <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406350498
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "nsenter";
> +  version = "0.2";
> +
> +  propagatedBuildInputs = [
> +    contextlib2
> +    argparse

```suggestion
```
