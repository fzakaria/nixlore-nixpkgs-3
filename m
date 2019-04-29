From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] py-solc: init at 3.2.0
Date: Mon, 29 Apr 2019 05:57:14 +0000
Message-ID: <48323.rc279242467@nixpkgs.nixlore.dev>
In-Reply-To: <48323.patch.43ee2c757252@nixpkgs.nixlore.dev>
References: <48323@nixpkgs.nixlore.dev> <48323.patch.43ee2c757252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48323#discussion_r279242467
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-solc/default.nix b/pkgs/development/python-modules/py-solc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # checks are disabled because test suite seem to be broken:
> +  # see here: https://github.com/ethereum/py-solc/issues/60
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python wrapper around the solc binary";
> +    license = licenses.mit;

Please add `homepage = "https://github.com/ethereum/py-solc";`
