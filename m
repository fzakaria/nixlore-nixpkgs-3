From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pip-tools: 3.1.0 -> 3.2.0
Date: Sun, 13 Jan 2019 14:43:56 +0000
Message-ID: <53546.rc247349415@nixpkgs.nixlore.dev>
In-Reply-To: <53546.patch.b1eb975c215b@nixpkgs.nixlore.dev>
References: <53546@nixpkgs.nixlore.dev> <53546.patch.b1eb975c215b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53546#discussion_r247349415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -3,12 +3,12 @@
>  
>  buildPythonPackage rec {
>    pname = "pip-tools";
> -  version = "3.1.0";
> +  version = "3.2.0";
>    name = pname + "-" + version;
>  
>    src = fetchurl {

`fetchPypi`
