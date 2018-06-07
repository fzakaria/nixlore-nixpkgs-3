From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-curator: fix on staging
Date: Thu, 07 Jun 2018 08:58:33 +0000
Message-ID: <41603.rc193673821@nixpkgs.nixlore.dev>
In-Reply-To: <41603.patch.2c7dd7237ec8@nixpkgs.nixlore.dev>
References: <41603@nixpkgs.nixlore.dev> <41603.patch.2c7dd7237ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41603#discussion_r193673821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
> @@ -5,12 +5,12 @@
>  
>  buildPythonPackage rec {
>    pname = "certifi";
> -  version = "2018.1.18";
> +  version = "2018.4.16";
>    name = "${pname}-${version}";

Please remove this line. `name` is set automatically.
