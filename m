From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bokeh: fix name format
Date: Sun, 27 May 2018 12:55:21 +0000
Message-ID: <41135.rc191075761@nixpkgs.nixlore.dev>
In-Reply-To: <41135.patch.95620f1cf5ea@nixpkgs.nixlore.dev>
References: <41135@nixpkgs.nixlore.dev> <41135.patch.95620f1cf5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41135#discussion_r191075761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
> @@ -33,7 +33,7 @@
>  
>  buildPythonPackage rec {
>    pname = "bokeh";
> -  name = "${pname}${version}";
> +  name = "${pname}-${version}";

You can just drop that line
