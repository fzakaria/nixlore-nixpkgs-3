From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 02:02:29 +0000
Message-ID: <35252.rc169518086@nixpkgs.nixlore.dev>
In-Reply-To: <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev> <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#discussion_r169518086
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -1,39 +1,43 @@
> [...]
>  buildPythonApplication rec {
>    pname = "papis";
> -  version = "0.5.2";
> +  version = "0.5.3";
>  
>    # Missing tests on Pypi
>    src = fetchFromGitHub {
>      owner = "alejandrogallo";

Github redirects from `https://github.com/alejandrogallo/papis` to `https://github.com/papis/papis` so this should be updated.
