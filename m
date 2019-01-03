From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Thu, 03 Jan 2019 08:28:19 +0000
Message-ID: <52939.rc244932309@nixpkgs.nixlore.dev>
In-Reply-To: <52939.r188925331@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.r188925331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r244932309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardX/default.nix b/pkgs/development/python-modules/tensorboardX/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lanpa";
> +    repo = "tensorboard-pytorch";
> +    inherit rev;
> +    sha256 = "1mxv800sxzjhzj91iy6gl6l736v1m5l1dhm0cxypph8kk53vxdbw";
> +  };
> +
> +  buildInputs = [ pytest ];

`checkInputs`
