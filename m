From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: init at 3.5.0
Date: Tue, 07 May 2019 13:05:08 +0000
Message-ID: <61065.rc281618408@nixpkgs.nixlore.dev>
In-Reply-To: <61065.rc281473025@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev> <61065.rc281473025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065#discussion_r281618408
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "3.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256:0lwdl06lbpnaqqjk8ap9dsags3bzma30z17v0zc7spng1gz8m6xj";
> +  };
> +
> +  doCheck = false;

Had no clue what that even does tbh, changes this to true which is default.
