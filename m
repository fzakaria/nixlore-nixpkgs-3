From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.9.0 -> 9.9.1
Date: Sun, 20 Dec 2026 05:13:13 +0000
Message-ID: <603274.c7881001929@nixpkgs.nixlore.dev>
In-Reply-To: <603274@nixpkgs.nixlore.dev>
References: <603274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603274#issuecomment-7881001929
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603274`
Commit: `741cd3adbb43aef772cc7fad8cd9639d3f98c645`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- brlcad
- mrtrix
- python313Packages.dicom2nifti
- python313Packages.gdcm
- python313Packages.itk
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python314Packages.dicom2nifti
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr

  :white_check_mark: 287 packages built:

- aclpubcheck
- adscan
- alpaca
- ants
- appcsxcad
- bambuddy
- c3d
- cai
- cgt-calc
- cloudcompare
- contact
- convertx
- crewai
- csxcad
- elastix
- elmerfem
- emgucv
- entwine
- exegol
- exhibit
- ezminc
- f3d
- fittrackee
- freecad
- froide
- froide-govplan
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- hindsight-api-slim
- howdy
- ifcopenshell
- itk (itk_5)
- itk_5_2
- kirocrew
- libgeotiff
- liblas
- librasterlite2
- libspatialite
- linux-enable-ir-emitter
- mapcache
- mapnik
- mapproxy
- mapserver
- markitdown
- markitdown-mcp
- merkaartor
- meshtastic
- mirtk
- mysql-workbench
- netboxPlugins.netbox-documents
- nominatim
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- octavePackages.mapping
- octavePackages.octproj
- openems
- openfoam
- openorienteering-mapper
- optiland
- osm2pgsql
- osmscout-server
- ossim
- otb
- overturemaps
- pandera
- paraview
- parmmg
- pcl
- pdal
- perlPackages.Tirex (perl5Packages.Tirex)
- postgresql15Packages.ogr_fdw
- postgresql15Packages.postgis
- postgresql16Packages.ogr_fdw
- postgresql16Packages.postgis
- postgresql17Packages.ogr_fdw
- postgresql17Packages.postgis
- postgresqlPackages.ogr_fdw (postgresql18Packages.ogr_fdw)
- postgresqlPackages.postgis (postgresql18Packages.postgis)
- postgresql19Packages.ogr_fdw
- postgresql19Packages.postgis
- proj
- py3dtiles
- pyspread
- python313Packages.alphashape
- python313Packages.antspyx
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.basemap
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.dm-sonnet
- python313Packages.drf-extra-fields
- python313Packages.earth2studio
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fiona
- python313Packages.folium
- python313Packages.gdal
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gstools
- python313Packages.ifcopenshell
- python313Packages.inequality
- python313Packages.labelbox
- python313Packages.layoutparser
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.markitdown
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mlcroissant
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.napari-nifti
- python313Packages.obspy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.opencv4Full
- python313Packages.opensfm
- python313Packages.optiland
- python313Packages.osmnx
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.plotnine
- python313Packages.py3dtiles
- python313Packages.pygmt
- python313Packages.pygrib
- python313Packages.pyiceberg
- python313Packages.pykrige
- python313Packages.pyogrio
- python313Packages.pyotb
- python313Packages.pyproj
- python313Packages.pyradiomics
- python313Packages.pyseries
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.simpleitk
- python313Packages.storage3
- python313Packages.streamlit-folium
- python313Packages.supabase
- python313Packages.tensorflow-datasets
- python313Packages.torchio
- python313Packages.unstructured-inference
- python313Packages.vtk
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.antspyx
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.basemap
- python314Packages.bsuite
- python314Packages.cartopy
- python314Packages.clu
- python314Packages.crewai
- python314Packages.daft
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap5
- python314Packages.dm-sonnet
- python314Packages.drf-extra-fields
- python314Packages.earth2studio
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gstools
- python314Packages.ifcopenshell
- python314Packages.inequality
- python314Packages.labelbox
- python314Packages.layoutparser
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.markitdown
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.napari-nifti
- python314Packages.obspy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opencv4Full
- python314Packages.opensfm
- python314Packages.optiland
- python314Packages.osmnx
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.plotnine
- python314Packages.py3dtiles
- python314Packages.pygmt
- python314Packages.pygrib
- python314Packages.pyiceberg
- python314Packages.pykrige
- python314Packages.pyogrio
- python314Packages.pyotb
- python314Packages.pyproj
- python314Packages.pyradiomics
- python314Packages.pyseries
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.simpleitk
- python314Packages.storage3
- python314Packages.streamlit-folium
- python314Packages.supabase
- python314Packages.tensorflow-datasets
- python314Packages.torchio
- python314Packages.unstructured-inference
- python314Packages.vtk
- python314Packages.wktutils
- pytrainer
- qcsxcad
- qgis
- qgis-ltr
- qmapshack
- rtabmap
- saga
- simpleitk
- smbcrawler
- spatialite-gui
- spatialite-tools
- sumo
- supercell-wx
- survex
- therion
- tocpdf
- tunnelx
- udig
- umap
- unstructured-api
- uvtools
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- xastir
- xygrib

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>	211 - remove_tile_jpg_memcached_0 (Not Run)
	214 - check_tile_jpg_memcached_1 (Not Run)
	217 - dirty_and_status_jpg_memcached (Not Run)
	218 - stats_urls_jpg_memcached (Not Run)
	221 - check_tile_png256_memcached_0 (Not Run)
	225 - check_tile_png256_memcached_1 (Not Run)
	228 - dirty_and_status_png256_memcached (Not Run)
	229 - stats_urls_png256_memcached (Not Run)
	232 - check_tile_png32_memcached_0 (Not Run)
	236 - check_tile_png32_memcached_1 (Not Run)
	239 - dirty_and_status_png32_memcached (Not Run)
	240 - stats_urls_png32_memcached (Not Run)
	243 - check_tile_webp_memcached_0 (Not Run)
	247 - check_tile_webp_memcached_1 (Not Run)
	250 - dirty_and_status_webp_memcached (Not Run)
	251 - stats_urls_webp_memcached (Not Run)
	254 - check_tile_add_tile_config_memcached_0 (Not Run)
	258 - check_tile_add_tile_config_memcached_1 (Not Run)
Errors while running CTest
make: *** [Makefile:94: test] Error 8</pre>

brlcad
<pre>1062/1066 Test  #572: bu_mappedfile_parallel_2048 ................................   Passed   13.04 sec
1063/1066 Test  #970: rt_search_stress ...........................................   Passed   12.80 sec
1064/1066 Test #1009: ged_test_drawing_select ....................................   Passed   12.83 sec
1065/1066 Test  #973: rt_prim_tess ...............................................   Passed   54.65 sec
1066/1066 Test  #574: bu_mappedfile_parallel_16384 ...............................   Passed  323.80 sec

99% tests passed, 1 tests failed out of 1066

Total Test time (real) = 324.36 sec

The following tests FAILED:
	239 - bu_parallel_test (Subprocess aborted)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:79: CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/build/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:14946: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:14953: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:202: check] Error 2</pre>

mrtrix
<pre>running &quot;tckmap&quot;... 4 of 4 passed
running &quot;tckresample&quot;... 5 of 5 passed
running &quot;tcksample&quot;... 8 of 8 passed
running &quot;tcksift&quot;... 1 of 1 passed
running &quot;tcksift2&quot;... 2 of 2 passed
running &quot;tcktransform&quot;... 1 of 1 passed
running &quot;tensor2metric&quot;... 8 of 8 passed
running &quot;transformcalc&quot;... 5 of 5 passed
running &quot;transformcompose&quot;... 4 of 4 passed
running &quot;transformconvert&quot;... 4 of 4 passed
running &quot;tsfdivide&quot;... 1 of 1 passed
running &quot;tsfmult&quot;... 1 of 1 passed
running &quot;tsfsmooth&quot;... 1 of 1 passed
running &quot;tsfthreshold&quot;... 2 of 2 passed
running &quot;vectorstats&quot;... 5 of 5 passed
running &quot;voxel2fixel&quot;... 1 of 1 passed
running &quot;warp2metric&quot;... 3 of 3 passed
running &quot;warpcorrect&quot;... 1 of 1 passed
running &quot;warpinit&quot;... 1 of 1 passed
Cleaning up temporary files... OK</pre>

python313Packages.gdcm
<pre>      |                     ^~~~~~~~~~~~~~
      |                     PyLong_FromLong
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_CSAElement_SetByteStringValue(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:49772:12: error: &#x27;PyString_AsString&#x27; was not declared in this scope
49772 |     arg2 = PyString_AsString(swig_obj[1]);
      |            ^~~~~~~~~~~~~~~~~
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:49776:25: error: &#x27;PyString_Size&#x27; was not declared in this scope; did you mean &#x27;PyMapping_Size&#x27;?
49776 |     Py_ssize_t length = PyString_Size(swig_obj[1]);
      |                         ^~~~~~~~~~~~~
      |                         PyMapping_Size
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_ImageCodec_GetDimensions(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: &#x27;PyInt_FromLong&#x27; was not declared in this scope; did you mean &#x27;PyLong_FromLong&#x27;?
102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make: *** [Makefile:169: all] Error 2</pre>

python313Packages.itk
<pre>[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector+vnl_rational-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 39%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkvnl-5.4.so
[ 39%] Built target itkvnl
make: *** [Makefile:159: all] Error 2</pre>
