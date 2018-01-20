From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Sat, 20 Jan 2018 11:06:28 +0000
Message-ID: <31180.rc162780099@nixpkgs.nixlore.dev>
In-Reply-To: <31180.rc159380244@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.rc159380244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r162780099
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-rpc/default.nix b/pkgs/development/python-modules/json-rpc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.10.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06cg6gmznh5hf5p7078a8r63zmpzr5n25sq2rv5dhv3q49jxlymr";
> +  };
> +
> +  buildInputs = [ tox ];

replaced it.
