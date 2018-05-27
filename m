From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 13:31:06 +0000
Message-ID: <41118.rc191076712@nixpkgs.nixlore.dev>
In-Reply-To: <41118.patch.0163b98641be@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev> <41118.patch.0163b98641be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#discussion_r191076712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rubymarshal/default.nix b/pkgs/development/python-modules/rubymarshal/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "131lbc18s3rlmby2dpbvi4msz13gqw6xvx067mh4zcx9npygn9r2";
> +  };
> +
> +  buildInputs = [ hypothesis ];

`propagatedBuildInputs`
