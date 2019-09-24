From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:12:07 +0000
Message-ID: <53416.rc327761628@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322037602@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322037602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327761628
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +				doCheck = false;
> +      };
> +
> +      ## from the author of Funkwhale 
> +      persisting-theory = super.buildPythonPackage rec {
> +        pname = "persisting-theory";
> +        version = "0.2.1";
> +        name = "${pname}-${version}";

fixed
