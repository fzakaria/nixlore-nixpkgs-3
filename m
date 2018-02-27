From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] move python packages owned by makefu into separate folders in python-modules
Date: Tue, 27 Feb 2018 14:19:21 +0000
Message-ID: <35842.rc170935748@nixpkgs.nixlore.dev>
In-Reply-To: <35842.patch.1aa8e259c701@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev> <35842.patch.1aa8e259c701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842#discussion_r170935748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/d2to1/default.nix b/pkgs/development/python-modules/d2to1/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "1a5z367b7dpd6dgi0w8pymb68aj2pblk8w04l2c8hibhj8dpl2b4";
> +  };
> +
> +  meta = with lib;{
> +    description = "Support for distutils2-like setup.cfg files as package metadata";
> +    homepage = https://pypi.python.org/pypi/d2to1;

https://github.com/embray/d2to1
