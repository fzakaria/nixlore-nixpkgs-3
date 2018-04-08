From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sun, 08 Apr 2018 13:34:16 +0000
Message-ID: <38566.rc179947946@nixpkgs.nixlore.dev>
In-Reply-To: <38566.rc179925248@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev> <38566.rc179925248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#discussion_r179947946
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Jupyter lab environment notebook server extension.";
> +    license = with licenses; [ bsd3 ];
> +    homepage = "http://jupyter.org/";

I agree that we should have the discussion at some point.

nixpkgs is already incoherent so going one way or another doesn't make much difference for new packages. In either case we can write a script that converts existing packages once the above discussion has been resolved.
