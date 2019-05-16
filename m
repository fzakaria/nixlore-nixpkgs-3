From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Thu, 16 May 2019 01:44:40 +0000
Message-ID: <61344.rc284512446@nixpkgs.nixlore.dev>
In-Reply-To: <61344.rc284505163@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.rc284505163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r284512446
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
> +    homepage = "https://github.com/RainerKuemmerle/g2o";

Sounds reasonable to me. Thanks for clarifying!
