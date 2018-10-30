From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Tue, 30 Oct 2018 12:16:57 +0000
Message-ID: <49342.rc229282188@nixpkgs.nixlore.dev>
In-Reply-To: <49342.rc228886238@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev> <49342.rc228886238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#discussion_r229282188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    six
> +  ];
> +
> +  # Can't build distribute #49340
> +  doCheck = false;

I'd prefer having a complete URL instead of only "#49340", someone might not get that this refers to GitHub.
