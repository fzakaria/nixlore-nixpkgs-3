From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpy: init at 1.7.7
Date: Sun, 13 Aug 2017 20:29:06 +0000
Message-ID: <28172.rc132852441@nixpkgs.nixlore.dev>
In-Reply-To: <28172.patch.b76acc95222e@nixpkgs.nixlore.dev>
References: <28172@nixpkgs.nixlore.dev> <28172.patch.b76acc95222e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28172#discussion_r132852441
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  name  = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1b4siirlkqic1lsn9bi9mnp8fpbpw1ijwv0z2i6r2zdrk3d6szs1";
> +  };
> +
> +  doCheck = false;

Why are the tests disabled? Always include a comment explaining why.
