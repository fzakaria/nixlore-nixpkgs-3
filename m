From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 16:22:26 +0000
Message-ID: <43900.c406807596@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406807596
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems to complain about mysql lib something:
```
checking for specified location of the MySQL UNIX socket... no
/nix/store/ryz3asl9wg7pm08lkix503kqhb2x1d0f-mariadb-connector-c-2.3.6/bin/mysql_config: unrecognized option '--libmysqld-libs'
checking for mysql_set_server_option in -lmysqlclient... no
configure: error: wrong mysql library version or lib not found. Check config.log for more information.
builder for '/nix/store/085kqlv8rsn3pvcjyw27n94ggdlxp189-php-7.1.19.drv' failed with exit code 1
```

Which isn't a problem on master
