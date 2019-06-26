From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql: drop support for deprecated package & module option
Date: Wed, 26 Jun 2019 00:47:48 +0000
Message-ID: <63786.rc297447397@nixpkgs.nixlore.dev>
In-Reply-To: <63786.rc297420974@nixpkgs.nixlore.dev>
References: <63786@nixpkgs.nixlore.dev> <63786.rc297420974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63786#discussion_r297447397
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -67,7 +67,7 @@
>      };
>  
>      nativeBuildInputs = [ cmake ];
> -    buildInputs = [ unixODBC mysql55 ];
> +    buildInputs = [ unixODBC mysql ];

It would be a real shame to drop instead of fix...
