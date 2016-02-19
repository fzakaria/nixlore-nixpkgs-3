From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdal-netcdf: GDAL with netCDF format support
Date: Fri, 19 Feb 2016 15:49:39 +0000
Message-ID: <13129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13129
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I added a copy of the GDAL package, with netCDF format support added.

bzizou@killeen:~/nixpkgs$ gdalinfo --formats |grep -i netcdf 
  GMT -raster- (rw): GMT NetCDF Grid Format  
  netCDF -raster- (rw+s): Network Common Data Format

cc @MarcWeber

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13129
base-commit: 3845649b89c7a24a360c4d988c6eb0c37cd28f5a
