From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sun, 14 Jul 2019 08:43:48 +0000
Message-ID: <64551.c511184668@nixpkgs.nixlore.dev>
In-Reply-To: <64551@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#issuecomment-511184668
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review pr 64551` passes on NixOS
tested a binary in most of the packages

```
50 package were build:
flightgear gdal gdal_1_11 gdal_2 grass libLAS libgeotiff libspatialite mapnik merkaartor mysqlWorkbench openorienteering-mapper openscenegraph_3_4 osm2pgsql osm2xmap postgis proj proj-datumgrid proj_5 python27Packages.basemap python27Packages.cartopy python27Packages.fiona python27Packages.geopandas python27Packages.owslib python27Packages.pyproj python27Packages.pyspread python27Packages.python-mapnik python27Packages.rasterio python27Packages.tilestache python27Packages.worldengine python37Packages.basemap python37Packages.cartopy python37Packages.fiona python37Packages.gdal python37Packages.geopandas python37Packages.osmnx python37Packages.owslib python37Packages.pyproj python37Packages.python-mapnik python37Packages.rasterio python37Packages.worldengine qgis qgis-unwrapped qmapshack readosm saga simgear spatialite_tools speed_dreams xastir
```
