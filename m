From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Sat, 21 Apr 2018 08:58:35 +0000
Message-ID: <39285.rc183204813@nixpkgs.nixlore.dev>
In-Reply-To: <39285.rc183191012@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev> <39285.rc183191012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#discussion_r183204813
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16640,16 +16640,16 @@ EOF
>  
>    canonicaljson = buildPythonPackage rec {
>      name = "canonicaljson-${version}";
> -    version = "1.0.0";
> +    version = "1.1.3";
>  
>      src = pkgs.fetchgit {

should work with `fetchPypi`, did not know that existed, on it.
