From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.1.26 -> 1.1.33
Date: Tue, 05 May 2020 04:16:52 +0000
Message-ID: <86865.r405483515@nixpkgs.nixlore.dev>
In-Reply-To: <86865@nixpkgs.nixlore.dev>
References: <86865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86865#pullrequestreview-405483515
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/86865
3 packages failed to build:
python27Packages.pymssql python37Packages.pymssql python38Packages.pymssql

14 packages built:
check-mssql-health freetds perl528Packages.DBDsybase perl530Packages.DBDsybase pgloader php72Extensions.pdo_dblib php73Extensions.pdo_dblib phpExtensions.pdo_dblib postgresqlPackages.tds_fdw python27Packages.python-sybase rubyPackages.tiny_tds rubyPackages_2_5.tiny_tds rubyPackages_2_7.tiny_tds sqsh
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
