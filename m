From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Sun, 14 May 2017 08:09:34 +0000
Message-ID: <25744.rc116374874@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.84a12d4a2e13@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.84a12d4a2e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116374874
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pglocks/default.nix b/pkgs/development/python-modules/django-pglocks/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ks4k0bk4457wfl3xgzr4v7xb0lxmnkhxwhlp0bbnmzipdafw1cl";
> +  };
> +
> +  doCheck = false;

include a comment explaining why you disable the tests
