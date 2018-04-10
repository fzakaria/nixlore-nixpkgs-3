From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 10:04:00 +0000
Message-ID: <37462.rc180363051@nixpkgs.nixlore.dev>
In-Reply-To: <37462.rc179923584@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.rc179923584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r180363051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  doCheck = ! isPy36; # progressbar is incompatible with Py3?
> +  checkInputs = [ progressbar mock ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +      Module for representing and manipulating file sizes with different prefix
> +      notations
> +    '';

It's okay for me. I don't think there's a general limit of 80 characters for nixpkgs.
