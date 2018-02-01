From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.ptyprocess: 0.5 -> 0.5.2
Date: Thu, 01 Feb 2018 09:49:16 +0000
Message-ID: <34487.rc165303035@nixpkgs.nixlore.dev>
In-Reply-To: <34487.patch.3d70e7de64ff@nixpkgs.nixlore.dev>
References: <34487@nixpkgs.nixlore.dev> <34487.patch.3d70e7de64ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34487#discussion_r165303035
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptyprocess/default.nix b/pkgs/development/python-modules/ptyprocess/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ptyprocess";
> +  version = "0.5.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256= "e64193f0047ad603b71f202332ab5527c5e52aa7c8b609704fc28c0dc20c4365";

Missing blank.
And why don't you use short hash? `0ra31k10v3629xq0kdn8lwmfbi97anmk48r03yvh7mks0kq96hg6`
