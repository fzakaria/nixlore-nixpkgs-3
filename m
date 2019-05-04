From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add MSSQL driver.
Date: Sat, 04 May 2019 00:43:31 +0000
Message-ID: <55626.rc280962146@nixpkgs.nixlore.dev>
In-Reply-To: <55626.patch.400d4479d77f@nixpkgs.nixlore.dev>
References: <55626@nixpkgs.nixlore.dev> <55626.patch.400d4479d77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55626#discussion_r280962146
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mssql/jdbc/default.nix b/pkgs/servers/sql/mssql/jdbc/default.nix
> @@ -0,0 +1,15 @@
> +{stdenv, fetchurl, ant, unzip}:

You aren't using `ant` or `unzip` here so please remove.
