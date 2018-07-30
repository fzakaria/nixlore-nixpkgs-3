From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 21:42:00 +0000
Message-ID: <44239.rc206331794@nixpkgs.nixlore.dev>
In-Reply-To: <44239.patch.339f78957e20@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.patch.339f78957e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206331794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aspy.yaml/default.nix b/pkgs/development/python-modules/aspy.yaml/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1ajb97kn044ximkzq2090h4yblrhw77540pwiw345cp7mwzy4xqa";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  meta = with lib; {
> +    description = "A few extensions to pyyaml.";

No period: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes (also for the other descriptions)
