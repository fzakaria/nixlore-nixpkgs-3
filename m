From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 12 Nov 2019 19:38:12 +0000
Message-ID: <71860.c553080171@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-553080171
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that use libmysqlclient - `grass kexi libreoffice glsurf kodi gerbil neko urweb haskellPackages.mysql php72 php73 cppdb gdal gdal_2 libagar libdbiDriversBase libgda redland opendbx poco tntdb unixODBCDrivers.mariadb wt3 wt4 lispPackages.clsql lua51Packages.luadbi-mysql lua52Packages.luadbi-mysql lua53Packages.luadbi-mysql luajitPackages.luadbi-mysql ocamlPackages.ocaml_mysql perlPackages.DBDmysql purePackages.glpk pythonPackages.MySQL_python pythonPackages.mysqlclient rPackages.RMySQL sysbench tora clickhouse slurm freeradius lighttpd dovecot opensmtpd postfix zabbix uwsgi mydumper kea mailutils thc-hydra collectd`
Maybe something is superfluous, or something is missing.
There are also packages in which mysql support is disabled by default.
