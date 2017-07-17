From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: init at 0.1.12
Date: Mon, 17 Jul 2017 07:59:45 +0000
Message-ID: <27432.rc127649116@nixpkgs.nixlore.dev>
In-Reply-To: <27432.patch.dca456bf8cc5@nixpkgs.nixlore.dev>
References: <27432@nixpkgs.nixlore.dev> <27432.patch.dca456bf8cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27432#discussion_r127649116
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "pytorch";
> +    repo = "pytorch";
> +    rev = version;
> +    sha256 = "0r8mf4xya76gz83y5z3hfxh0rydkydafhipl8g7d0bfrgw961jy9";
> +  };
> +
> +  checkPhase = ''
> +    bash test/run_test.sh

`${stdenv.shell}` ?
