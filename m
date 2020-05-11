From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Mon, 11 May 2020 13:04:59 +0000
Message-ID: <86900.rc423023643@nixpkgs.nixlore.dev>
In-Reply-To: <86900.rc422957515@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.rc422957515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r423023643
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -61,6 +61,19 @@
> [...]
> +      MariaDB has been updated to 10.4, MariaDB Galera to 26.4.
> +      Before you upgrade, it would be best to take a backup of your database.
> +      For MariaDB Galera Cluster, see <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104-with-galera-cluster/">Upgrading
> +      from MariaDB 10.3 to MariaDB 10.4 with Galera Cluster</link> instead.
> +      Before doing the upgrade read <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104/#incompatible-changes-between-103-and-104">Incompatible
> +      Changes Between 10.3 and 10.4</link>.
> +      MariaDB 10.4 introduces a number of changes to the authentication process, intended to make things easier and more
> +      intuitive. See <link xlink:href="https://mariadb.com/kb/en/authentication-from-mariadb-104/">Authentication from MariaDB 10.4</link>.

When updating, the old authentication method is used. With a new installation it is used `unix_socket` authentication.
