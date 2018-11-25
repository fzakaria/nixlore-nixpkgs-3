From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 23:21:37 +0000
Message-ID: <50951.rc236095783@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.d9d8bcbb99f6@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.d9d8bcbb99f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236095783
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyepsg/default.nix b/pkgs/development/python-modules/pyepsg/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "pyepsg";
> +  version = "0.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ng0k140kzq3xcffi4vy10py4cmwzfy8anccysw3vgn1x30ghzjr";
> +  };
> +

I'm not seeing any tests so they need to be disabled.
