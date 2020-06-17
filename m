From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Wed, 17 Jun 2020 23:24:25 +0000
Message-ID: <77155.rc441885993@nixpkgs.nixlore.dev>
In-Reply-To: <77155.patch.75287d144687@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev> <77155.patch.75287d144687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#discussion_r441885993
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test-tube/default.nix b/pkgs/development/python-modules/test-tube/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    future
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyTorch Lightning is the lightweight PyTorch wrapper for ML researchers. Scale your models. Write less boilerplate";
> +    homepage = https://github.com/williamFalcon/pytorch-lightning;
> +    license = licenses.asl20;
> +    # maintainers = [ maintainers. ];

`maintainers` should be set
