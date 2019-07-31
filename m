From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-vipaccess: init at 0.10.3
Date: Wed, 31 Jul 2019 05:16:36 +0000
Message-ID: <65570.rc309041690@nixpkgs.nixlore.dev>
In-Reply-To: <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
References: <65570@nixpkgs.nixlore.dev> <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65570#discussion_r309041690
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A free software implementation of Symantec's VIP Access application and protocol";
> +    homepage = "https://github.com/dlenski/python-vipaccess";
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = with stdenv.lib.maintainers; [ aw ];

```suggestion
    maintainers = with maintainers; [ aw ];
```
