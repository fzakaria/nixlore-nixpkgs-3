From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Wed, 08 May 2019 19:43:19 +0000
Message-ID: <61094.rc282219328@nixpkgs.nixlore.dev>
In-Reply-To: <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r282219328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxl3/default.nix b/pkgs/development/python-modules/pyxl3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # tests require weird codec installation
> +  # which is not necissary for major use of package
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python 3 port of pyxl for writing structured and reusable inline HTML";
> +    homepage = http://github.com/gvanrossum/pyxl3;
> +    license = licenses.http://www.apache.org/licenses/LICENSE-2.0;

```suggestion
    license = licenses.asl20;
```
