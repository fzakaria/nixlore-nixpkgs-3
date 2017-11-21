From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Tue, 21 Nov 2017 03:24:15 +0000
Message-ID: <31871.rc152171221@nixpkgs.nixlore.dev>
In-Reply-To: <31871.patch.c8300a059687@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev> <31871.patch.c8300a059687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#discussion_r152171221
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-oauth2/default.nix b/pkgs/development/python-modules/python-oauth2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0a1d0qnlgm07wq9r9bbm5jqkqry73w34m87p0141bk76lg7bb0sm";
> +  };
> +  
> +  doCheck = false;

Please add a comment why you are skipping tests
