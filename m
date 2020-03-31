From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Shapely: 1.6.4.post2 -> 1.7.0
Date: Tue, 31 Mar 2020 01:57:26 +0000
Message-ID: <83673.r384352225@nixpkgs.nixlore.dev>
In-Reply-To: <83673@nixpkgs.nixlore.dev>
References: <83673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83673#pullrequestreview-384352225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/83673
1 package failed to build:
python38Packages.apache-airflow

43 packages built:
apache-airflow buku cura curaLulzbot python27Packages.descartes python27Packages.flask-admin python27Packages.geoalchemy2 python27Packages.labelbox python27Packages.pyosmium python27Packages.shapely python37Packages.aplpy python37Packages.basemap python37Packages.cartopy python37Packages.descartes python37Packages.flask-admin python37Packages.geoalchemy2 python37Packages.geopandas python37Packages.imgaug python37Packages.labelbox python37Packages.mask-rcnn python37Packages.osmnx python37Packages.owslib python37Packages.pyosmium python37Packages.pyproj python37Packages.shapely python37Packages.uranium python38Packages.aplpy python38Packages.basemap python38Packages.cartopy python38Packages.descartes python38Packages.flask-admin python38Packages.geoalchemy2 python38Packages.geopandas python38Packages.imgaug python38Packages.labelbox python38Packages.osmnx python38Packages.owslib python38Packages.pyosmium python38Packages.pyproj python38Packages.shapely python38Packages.uranium qgis qgis-unwrapped
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
