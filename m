From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:16:15 +0000
Message-ID: <53416.rc245867066@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r190079649@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r190079649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245867066
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/requirements.nix b/nixos/modules/services/web-apps/funkwhale/requirements.nix
> @@ -0,0 +1,1788 @@
> [...]
> +      };
> +    };
> +
> +
> +
> +    "rsa" = python.mkDerivation {
> +      name = "rsa-4.0";
> +      src = pkgs.fetchurl { url = "https://files.pythonhosted.org/packages/cb/d0/8f99b91432a60ca4b1cd478fd0bdf28c1901c58e3a9f14f4ba3dba86b57f/rsa-4.0.tar.gz"; sha256 = "1a83640640573

Read https://nixos.org/nixpkgs/manual/#contributing on how to contribute python packages. pypi2nix isn't desired because of these large files. Take a look at other python packages.
