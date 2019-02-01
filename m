From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport fixes to Dask and Distributed to release-18.09
Date: Fri, 01 Feb 2019 01:37:49 +0000
Message-ID: <54974.rc252908433@nixpkgs.nixlore.dev>
In-Reply-To: <54974.rc252534995@nixpkgs.nixlore.dev>
References: <54974@nixpkgs.nixlore.dev> <54974.rc252534995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54974#discussion_r252908433
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, pythonOlder
> +, futures
> +, singledispatch
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "distributed";
> +  version = "1.22.1";

That could be a separate PR?
