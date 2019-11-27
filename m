From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-fulltoc: init at 1.2.0
Date: Wed, 27 Nov 2019 18:40:31 +0000
Message-ID: <74346.rc351444928@nixpkgs.nixlore.dev>
In-Reply-To: <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
References: <74346@nixpkgs.nixlore.dev> <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74346#discussion_r351444928
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.2.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1nbwflv9szyh37yr075xhck8b4gg2c7g3sa38mfi7wv7qhpxcif8";
> +
> +  };
> +
> +  buildInputs = [ pbr ];

```suggestion
  nativeBuildInputs = [ pbr ];
```
