From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cozy
Date: Mon, 16 Jul 2018 04:05:09 +0000
Message-ID: <43437.rc202570328@nixpkgs.nixlore.dev>
In-Reply-To: <43437.patch.14c88b67c14f@nixpkgs.nixlore.dev>
References: <43437@nixpkgs.nixlore.dev> <43437.patch.14c88b67c14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43437#discussion_r202570328
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-igraph/default.nix b/pkgs/development/python-modules/python-igraph/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0xp61zz710qlzhmzbfr65d5flvsi8zf2xy78s6rsszh719wl5sm5";
> +  };
> +
> +  meta = {
> +    description = "High performance graph data structures and algorithms";
> +    maintainers = [ lib.maintainers.MostAwesomeDude ];

Please add the license.
