From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: 4.8.4 -> 4.8.8
Date: Fri, 09 Nov 2018 13:36:13 +0000
Message-ID: <50019.c437361285@nixpkgs.nixlore.dev>
In-Reply-To: <50019@nixpkgs.nixlore.dev>
References: <50019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50019#issuecomment-437361285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50019&attempt_id=fcb52b69-cd7d-434e-b741-66e05b1133a5)

Attempted: opencpn

Partial log (click to expand)
```
/nix/store/spayd3dagxy3xml2psswm25bv19b3avg-cmake-3.12.1/bin/cmake -P CMakeFiles/S57ENC.dir/cmake_clean_target.cmake
/nix/store/spayd3dagxy3xml2psswm25bv19b3avg-cmake-3.12.1/bin/cmake -E cmake_link_script CMakeFiles/S57ENC.dir/link.txt --verbose=1
/nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ar qc libS57ENC.a  CMakeFiles/S57ENC.dir/src/TexFont.cpp.o CMakeFiles/S57ENC.dir/src/s52cnsy.cpp.o CMakeFiles/S57ENC.dir/src/s52plib.cpp.o CMakeFiles/S57ENC.dir/src/s52utils.cpp.o CMakeFiles/S57ENC.dir/src/s57chart.cpp.o CMakeFiles/S57ENC.dir/src/cm93.cpp.o CMakeFiles/S57ENC.dir/src/mygeom.cpp.o CMakeFiles/S57ENC.dir/src/Osenc.cpp.o CMakeFiles/S57ENC.dir/src/s57RegistrarMgr.cpp.o CMakeFiles/S57ENC.dir/src/s57obj.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddffielddefn.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfmodule.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfrecord.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfsubfielddefn.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddffield.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfutils.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ddfrecordindex.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_conv.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_csv.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_error.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_findfile.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_minixml.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_path.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_string.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_vsisimple.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cplgetsymbol.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ograssemblepolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrcurve.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfeature.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfeaturedefn.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfielddefn.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometry.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometrycollection.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometryfactory.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlinearring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlinestring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultilinestring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultipoint.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultipolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrpoint.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrpolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrs57datasource.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlayer.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrs57layer.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrutils.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57classregistrar.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57featuredefns.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57reader.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/gdal_misc.cpp.o
/nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ranlib libS57ENC.a
make[2]: Leaving directory '/build/source/build'
[ 57%] Built target S57ENC
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:155: all] Error 2
builder for '/nix/store/00ijjzh3khfmwcc86yvlj2h08h4mxcc6-opencpn-4.8.8.drv' failed with exit code 2
error: build of '/nix/store/00ijjzh3khfmwcc86yvlj2h08h4mxcc6-opencpn-4.8.8.drv' failed
```
