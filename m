From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jupyterhub - the sequel
Date: Thu, 23 Nov 2017 02:32:03 +0000
Message-ID: <31950.rc152715785@nixpkgs.nixlore.dev>
In-Reply-To: <31950.patch.df4b90b3f43b@nixpkgs.nixlore.dev>
References: <31950@nixpkgs.nixlore.dev> <31950.patch.df4b90b3f43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31950#discussion_r152715785
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    alembic ipython jinja2 pamela python-oauth2 requests sqlalchemy tornado
> +    traitlets
> +  ];
> +
> +  # Disable tests because they take an excessive amount of time to complete.

How long is an excessive amount of time?
