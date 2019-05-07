From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.7.1 -> 3.7.2
Date: Tue, 07 May 2019 08:38:44 +0000
Message-ID: <60972.r234382477@nixpkgs.nixlore.dev>
In-Reply-To: <60972@nixpkgs.nixlore.dev>
References: <60972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60972#pullrequestreview-234382477
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I could nix-review it too:
```shell
7 package failed to build:
merkaartor openspace python27Packages.cartopy python27Packages.rasterio python27Packages.worldengine python37Packages.basemap
python37Packages.worldengine

45 package were build:
cura flightgear gdal gdal_1_11 geos grass libLAS libspatialite mapnik mysqlWorkbench openorienteering-mapper openscenegraph_3_4 postgis
python27Packages.basemap python27Packages.descartes python27Packages.fiona python27Packages.geoalchemy2 python27Packages.geopandas
python27Packages.osmnx python27Packages.pyspread python27Packages.python-mapnik python27Packages.shapely python27Packages.tilestache
python37Packages.aplpy python37Packages.cartopy python37Packages.descartes python37Packages.fiona python37Packages.gdal
python37Packages.geoalchemy2 python37Packages.geopandas python37Packages.osmnx python37Packages.python-mapnik python37Packages.rasterio
python37Packages.shapely python37Packages.uranium qgis qgis-unwrapped qmapshack readosm saga saga_2_3_2 simgear spatialite_tools
speed_dreams xastir
```

The one failing were already failing on master

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
