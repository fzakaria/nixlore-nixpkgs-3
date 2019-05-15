From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Wed, 15 May 2019 16:41:41 +0000
Message-ID: <61344.rc284349468@nixpkgs.nixlore.dev>
In-Reply-To: <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r284349468
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ eigen suitesparse ];
> +
> +  meta = {
> +    description = "A General Framework for Graph Optimization";
> +    homepage = https://github.com/RainerKuemmerle/g2o;

At some point in the future unquoted urls will become deprecated, so if you don't mind could you please quote this?
