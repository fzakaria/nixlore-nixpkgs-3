From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Mon, 30 Jan 2017 20:13:43 +0000
Message-ID: <22165.rc98530369@nixpkgs.nixlore.dev>
In-Reply-To: <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.patch.be8790ebc0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98530369
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pgroonga/default.nix b/pkgs/servers/sql/postgresql/pgroonga/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A PostgreSQL extension to use Groonga as the index";
> +    longDescription = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";
> +    homepage = https://pgroonga.github.io/;
> +    license = licenses.postgresql;
> +    maintainers = [ ];

@DerTim1, would you like to maintain the package?
