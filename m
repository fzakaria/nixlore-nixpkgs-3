From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.1 -> 3.0.3
Date: Thu, 30 Jan 2020 10:47:45 +0000
Message-ID: <78774.r350731620@nixpkgs.nixlore.dev>
In-Reply-To: <78774@nixpkgs.nixlore.dev>
References: <78774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78774#pullrequestreview-350731620
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good for me. Thanks for the PR !

Everything builds fine (except for mysql-workbench which is also broken on master)

```
1 package failed to build:
mysql-workbench

26 package built:
gdal grass libLAS mapnik merkaartor openorienteering-mapper perl528Packages.Tirex perl530Packages.Tirex postgresqlPackages.postgis python27Packages.cartopy python27Packages.python-mapnik python27Packages.tilestache python27Packages.worldengine python37Packages.cartopy python37Packages.gdal python37Packages.python-mapnik worldengine-cli python38Packages.cartopy python38Packages.gdal python38Packages.python-mapnik python38Packages.worldengine qgis qgis-unwrapped qlandkartegt qmapshack saga
```

Reviewed-by: lsix <lsix@users.noreply.github.com>
