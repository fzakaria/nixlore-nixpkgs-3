From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Fri, 10 Jan 2020 18:31:49 +0000
Message-ID: <77155.rc365370879@nixpkgs.nixlore.dev>
In-Reply-To: <77155.patch.27d0518c6342@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev> <77155.patch.27d0518c6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#discussion_r365370879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  #   pytest
> +  # ];
> +
> +  meta = with lib; {
> +    description = "PyTorch Lightning is the lightweight PyTorch wrapper for ML researchers";
> +    homepage = https://github.com/williamFalcon/pytorch-lightning;
> +    license = licenses.asl20;
> +    # maintainers = [ maintainers. ];

please add yourself as a maintainer
