From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Tue, 14 May 2019 10:55:52 +0000
Message-ID: <61344.rc283739692@nixpkgs.nixlore.dev>
In-Reply-To: <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.patch.655e9dcfd8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r283739692
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "9b41a4ea5ade8e1250b9c1b279f3a9c098811b5a";
> +    sha256 = "1rgrz6zxiinrik3lgwgvsmlww1m2fnpjmvcx1mf62xi1s2ma5w2i";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ eigen suitesparse ];
> +
> +  meta = {

Please add a value for `homepage` and `platforms`
