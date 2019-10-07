From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.7.2 -> 3.7.3
Date: Mon, 07 Oct 2019 21:26:55 +0000
Message-ID: <70592.r298421374@nixpkgs.nixlore.dev>
In-Reply-To: <70592@nixpkgs.nixlore.dev>
References: <70592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70592#pullrequestreview-298421374
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 broken on master)
diff LGTM

```
[58 built (2 failed), 410 copied (3148.6 MiB), 657.4 MiB DL]
error: build of '/nix/store/qkj6vgzkg3xkrav12l0qaqd2g8hgldnv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70592
8 package are marked as broken and were skipped:
gazebo gazebo-headless gazeboSimulator.gazebo6 gazeboSimulator.gazebo6-headless gazeboSimulator.gazebo7 gazeboSimulator.gazebo7-headless gplates openspace

2 package failed to build:
mysql-workbench python37Packages.cartopy

45 package were build:
cura curaLulzbot gdal gdal_1_11 gdal_2 geos grass libLAS libspatialite mapnik merkaartor openorienteering-mapper postgresqlPackages.postgis python27Packages.basemap python27Packages.cartopy python27Packages.descartes python27Packages.fiona python27Packages.geoalchemy2 python27Packages.geopandas python27Packages.pyspread python27Packages.python-mapnik python27Packages.rasterio python27Packages.shapely python27Packages.tilestache python27Packages.worldengine python37Packages.aplpy python37Packages.basemap python37Packages.descartes python37Packages.fiona python37Packages.gdal python37Packages.geoalchemy2 python37Packages.geopandas python37Packages.osmnx python37Packages.python-mapnik python37Packages.rasterio python37Packages.shapely python37Packages.uranium worldengine-cli qgis qgis-unwrapped qlandkartegt qmapshack readosm saga spatialite_tools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
