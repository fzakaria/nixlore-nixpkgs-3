From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 08:11:20 +0000
Message-ID: <65775.rc310025503@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310025503
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "0z9f25d2wpf3lnqzmmnrlvl5b1f7kqwjjf4nzs9x2bpf91s5zny1";
> +  };
> +
> +  propagatedBuildInputs = [ pytest ];
> +
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
