From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Wed, 08 May 2019 19:44:07 +0000
Message-ID: <61094.rc282219607@nixpkgs.nixlore.dev>
In-Reply-To: <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.patch.184c9dffb87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r282219607
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxl3/default.nix b/pkgs/development/python-modules/pyxl3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [ unittest2 ];
> +
> +  checkPhase = ''
> +     ${python.interpreter} tests/test_basic.py
> +  '';
> +
> +  # tests require weird codec installation
> +  # which is not necissary for major use of package

```suggestion
  # which is not necessary for major use of package
```
