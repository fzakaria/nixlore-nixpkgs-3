From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 11:21:26 +0000
Message-ID: <49342.rc228886162@nixpkgs.nixlore.dev>
In-Reply-To: <49342.patch.4278088c4c88@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev> <49342.patch.4278088c4c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#discussion_r228886162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "The video game rating system";
> +    homepage = "https://trueskill.org";
> +    license = [
> +      licenses.bsd3
> +    ];

`license = licenses.bsd3`
