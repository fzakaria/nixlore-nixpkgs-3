From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pybrowserid: move expression and 0.9.2 -> 0.14.0
Date: Sat, 30 Jun 2018 12:19:34 +0000
Message-ID: <42814.rc199321483@nixpkgs.nixlore.dev>
In-Reply-To: <42814.rc199321444@nixpkgs.nixlore.dev>
References: <42814@nixpkgs.nixlore.dev> <42814.rc199321444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42814#discussion_r199321483
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybrowserid/default.nix b/pkgs/development/python-modules/pybrowserid/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qvi79kfb8x9kxkm5lw2mp42hm82cpps1xknmsb5ghkwx1lpc8kc";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  buildInputs = [ mock ];

Ahh, yeah.
