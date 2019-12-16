From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Mon, 16 Dec 2019 17:29:28 +0000
Message-ID: <72365.rc358366275@nixpkgs.nixlore.dev>
In-Reply-To: <72365.rc357977423@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev> <72365.rc357977423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#discussion_r358366275
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -28,8 +28,86 @@ in
> [...]
> +            <link xlink:href="https://www.postgresql.org/docs/current/manage-ag-createdb.html">Creating a Database</link>,
> +            <link xlink:href="https://www.postgresql.org/docs/current/sql-reassign-owned.html">REASSIGN OWNED</link>
> +            and
> +            <link xlink:href="https://www.postgresql.org/docs/current/sql-alterdatabase.html">ALTER DATABASE</link>
> +            for more details.
> +          '';
> +        };
> +        extensions = mkOption {

It's not impossible I am remembering this from an older version, but I have this nagging feeling that something was iffy here. Best to test, I agree.
