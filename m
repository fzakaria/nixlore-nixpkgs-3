From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:27:59 +0000
Message-ID: <53416.rc322144949@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285378231@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285378231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322144949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +  propagatedBuildInputs = [ redis ];
> +
> +  # Test fail
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Python extension that wraps protocol parsing code in hiredis. It primarily speeds up parsing of multi bulk replies";

This description is too long. Can we shorten it and not use a period at the end?
