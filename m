From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 10:55:02 +0000
Message-ID: <38957.rc181578381@nixpkgs.nixlore.dev>
In-Reply-To: <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev> <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#discussion_r181578381
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysensors/default.nix b/pkgs/development/python-modules/pysensors/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  propagatedBuildInputs = [ lm_sensors ];
> +
> +  meta = with stdenv.lib; {
> +    maintainers = with maintainers; [ guibou ];
> +    description = "Easy hardware health monitoring in Python for Linux systems";
> +    homepage = "http://pysensors.readthedocs.org";
> +    licence = licencses.bsd2;

`licenses`
