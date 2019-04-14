From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Sun, 14 Apr 2019 00:30:56 +0000
Message-ID: <59292.rc275136642@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274762792@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274762792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r275136642
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake perl ];
> +  buildInputs = [ postgresql boost gmp cgal mpfr ];
> +
> +  src = fetchFromGitHub {
> +    owner  = "pgRouting";
> +    repo   = pname;
> +    rev    = "refs/tags/v${version}";

Done!
