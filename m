From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: init at 0.4.0
Date: Thu, 11 Apr 2019 12:28:38 +0000
Message-ID: <59306.rc274397266@nixpkgs.nixlore.dev>
In-Reply-To: <59306.patch.9e236d63dbc3@nixpkgs.nixlore.dev>
References: <59306@nixpkgs.nixlore.dev> <59306.patch.9e236d63dbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59306#discussion_r274397266
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1n1448vrigz6jc73b3abq53lpwcggdwq93cjxqb2hn87qcqlyii7";
> +  };
> +
> +  cargoSha256 = "0awfq9fhcin2q6mvv54xw6i6pxhdp9xa1cpx3jmpf3a6h8l6s9wp";
> +
> +  doCheck = false;

Please add a short note why you had to disable the test or make them work.
