From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 12 Jul 2018 06:57:27 +0000
Message-ID: <43260.rc201927122@nixpkgs.nixlore.dev>
In-Reply-To: <43260.patch.7487510d04e0@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev> <43260.patch.7487510d04e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#discussion_r201927122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/palettable/default.nix b/pkgs/development/python-modules/palettable/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  checkPhase = ''
> +    pytest 
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Palettable (formerly brewer2mpl) is a library of color palettes for Python";
> +    homepage = https://jiffyclub.github.io/palettable/;
> +    license = licenses.free;

MIT: https://github.com/jiffyclub/palettable/blob/master/license.txt
