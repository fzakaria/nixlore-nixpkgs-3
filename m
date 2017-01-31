From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: init at 1.1.9
Date: Tue, 31 Jan 2017 08:21:15 +0000
Message-ID: <22165.rc98615815@nixpkgs.nixlore.dev>
In-Reply-To: <22165.rc98530369@nixpkgs.nixlore.dev>
References: <22165@nixpkgs.nixlore.dev> <22165.rc98530369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22165#discussion_r98615815
X-GitHub-Login: DerTim1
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

Ok, persuaded...
