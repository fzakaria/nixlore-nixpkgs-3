From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql: drop support for deprecated package & module option
Date: Thu, 27 Jun 2019 16:13:19 +0000
Message-ID: <63786.rc298258233@nixpkgs.nixlore.dev>
In-Reply-To: <63786.rc297420974@nixpkgs.nixlore.dev>
References: <63786@nixpkgs.nixlore.dev> <63786.rc297420974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63786#discussion_r298258233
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

Maybe this will be fixed in a follow up PR.
