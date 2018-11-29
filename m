From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 17:45:51 +0000
Message-ID: <51179.rc237590935@nixpkgs.nixlore.dev>
In-Reply-To: <51179.patch.0f0114f0a6c0@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.patch.0f0114f0a6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r237590935
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face/default.nix b/pkgs/development/python-modules/face/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0zdp5qlrhxf4dypvvd0zr7zxj2svkz9wblp37vgw01wvcy9b1ds7";
> +  };
> +
> +  propagatedBuildInputs = [ boltons ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = "py.test face/test";

Why not use `pytest`?
