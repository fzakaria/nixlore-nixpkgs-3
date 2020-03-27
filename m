From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:44:33 +0000
Message-ID: <83518.rc399470757@nixpkgs.nixlore.dev>
In-Reply-To: <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399470757
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +# tensorflow/tensorboard is built from a downloaded wheel, because
> +# https://github.com/tensorflow/tensorboard/issues/719 blocks
> +# buildBazelPackage.
> +
> +buildPythonPackage rec {
> +  pname = "tensorflow-tensorboard";
> +  version = "2.0.0";

why does 1 have version 2.1.0 and 2 have 2.0.0?
