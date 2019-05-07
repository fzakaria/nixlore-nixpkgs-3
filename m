From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 00:03:17 +0000
Message-ID: <60952.rc281414629@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc281379269@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc281379269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281414629
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "redeclipse";
> +  version = "1.6.0";
> +
> +  srcs = map (smod:

I vaguely remember a reason when I started packaging, but the source tarball seems to work so I've changed the sources.
