From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 19:04:47 +0000
Message-ID: <38566.rc179925253@nixpkgs.nixlore.dev>
In-Reply-To: <38566.patch.636c6344433d@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev> <38566.patch.636c6344433d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#discussion_r179925253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab_launcher/default.nix b/pkgs/development/python-modules/jupyterlab_launcher/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  # depends on requests and a bunch of other libraries
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "This package is used to launch an application built using JupyterLab";
> +    license = with licenses; [ bsd3 ];
> +    homepage = "http://jupyter.org/";

no quotes
