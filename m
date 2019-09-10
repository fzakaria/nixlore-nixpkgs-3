From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mulpyplexer: init at 0.08
Date: Tue, 10 Sep 2019 17:23:14 +0000
Message-ID: <68429.rc322867788@nixpkgs.nixlore.dev>
In-Reply-To: <68429.patch.d396d8e3e4c8@nixpkgs.nixlore.dev>
References: <68429@nixpkgs.nixlore.dev> <68429.patch.d396d8e3e4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68429#discussion_r322867788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mulpyplexer/default.nix b/pkgs/development/python-modules/mulpyplexer/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, pkgs

please avoid importing pkgs :)
```suggestion
, lib
```
