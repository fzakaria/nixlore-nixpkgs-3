From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 4.8.2 -> 4.8.4
Date: Mon, 30 Apr 2018 19:57:22 +0000
Message-ID: <39745.c385510635@nixpkgs.nixlore.dev>
In-Reply-To: <39745@nixpkgs.nixlore.dev>
References: <39745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39745#issuecomment-385510635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39745&attempt_id=15dd9363-58c0-462c-863e-6f44449b42dd)

Attempted: opencpn

Partial log (click to expand)
```
/nix/store/xi8cz3x387a83bqdb55jdzajsvlncl1g-cmake-3.10.2/bin/cmake -P CMakeFiles/S57ENC.dir/cmake_clean_target.cmake
/nix/store/xi8cz3x387a83bqdb55jdzajsvlncl1g-cmake-3.10.2/bin/cmake -E cmake_link_script CMakeFiles/S57ENC.dir/link.txt --verbose=1
/nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/ar qc libS57ENC.a  CMakeFiles/S57ENC.dir/src/TexFont.cpp.o CMakeFiles/S57ENC.dir/src/s52cnsy.cpp.o CMakeFiles/S57ENC.dir/src/s52plib.cpp.o CMakeFiles/S57ENC.dir/src/s52utils.cpp.o CMakeFiles/S57ENC.dir/src/s57chart.cpp.o CMakeFiles/S57ENC.dir/src/cm93.cpp.o CMakeFiles/S57ENC.dir/src/mygeom.cpp.o CMakeFiles/S57ENC.dir/src/Osenc.cpp.o CMakeFiles/S57ENC.dir/src/s57RegistrarMgr.cpp.o CMakeFiles/S57ENC.dir/src/s57obj.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddffielddefn.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfmodule.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfrecord.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfsubfielddefn.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddffield.cpp.o CMakeFiles/S57ENC.dir/src/myiso8211/ddfutils.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ddfrecordindex.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_conv.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_csv.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_error.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_findfile.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_minixml.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_path.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_string.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cpl_vsisimple.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/cplgetsymbol.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ograssemblepolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrcurve.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfeature.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfeaturedefn.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrfielddefn.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometry.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometrycollection.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrgeometryfactory.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlinearring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlinestring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultilinestring.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultipoint.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrmultipolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrpoint.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrpolygon.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrs57datasource.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrlayer.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrs57layer.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/ogrutils.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57classregistrar.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57featuredefns.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/s57reader.cpp.o CMakeFiles/S57ENC.dir/src/mygdal/gdal_misc.cpp.o
/nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/ranlib libS57ENC.a
make[2]: Leaving directory '/build/source/build'
[ 57%] Built target S57ENC
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:155: all] Error 2
builder for '/nix/store/linirnff99ffz78mnhwh7zckni29xv33-opencpn-4.8.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/linirnff99ffz78mnhwh7zckni29xv33-opencpn-4.8.4.drv' failed
```
