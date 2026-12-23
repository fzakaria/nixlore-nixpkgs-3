From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Wed, 23 Dec 2026 10:38:50 +0000
Message-ID: <606194.c7989353952@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-7989353952
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223103850.56xW-s5yvagl4o5NdTPx-gqm3HMNdVahsKCFHVXrGK8@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194 --checkout commit`
Commit: `e33eab7d903bd715338891ebbc7af980aaec1227`

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- openfoam
- optiland
- paraview
- python313Packages.dicom2nifti
- python313Packages.gdcm
- python313Packages.optiland
- python314Packages.dicom2nifti
- python314Packages.gdcm
- python314Packages.optiland

  ✅ 291 packages built:

- aclpubcheck
- aider-chat-with-browser
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-help
- ants
- bambuddy
- elmerfem
- aider-chat-full
- exegol
- cgt-calc
- gdal (python314Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- grass
- haskellPackages.hgdal
- f3d
- headroom
- cai
- itk (itk_5)
- itk_5_2
- kirocrew
- langgraph-cli
- mapcache
- mapnik
- mapproxy
- mapserver
- markitdown
- markitdown-mcp
- merkaartor
- mlflow-server
- ocamlPackages.gdal (ocamlPackages_latest.gdal)
- octavePackages.dicom
- froide-govplan
- openorienteering-mapper
- overturemaps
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
- pandera
- humanbound
- hindsight-api-slim
- python313Packages.antspyx
- python313Packages.alphashape
- python313Packages.cartopy
- python313Packages.bsuite
- python313Packages.databricks-sdk
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.async-tiff
- python313Packages.drf-extra-fields
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.async-geotiff
- python313Packages.fast-simplification
- python313Packages.daft
- python313Packages.fiona
- python313Packages.gdal
- python313Packages.f3d
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.geoarrow-pyarrow
- python313Packages.gstools
- python313Packages.folium
- python313Packages.inequality
- python313Packages.great-tables
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.jupysql-plugin
- python313Packages.earth2studio
- python313Packages.langchain-google-genai
- python313Packages.langchain-huggingface
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-protocol
- python313Packages.langchain-sail
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.langsmith
- python313Packages.langchain-groq
- python313Packages.layoutparser
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.lida
- python313Packages.mayavi
- python313Packages.langchain-fireworks
- python313Packages.mlcroissant
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.jupysql
- python313Packages.mlflow
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.nemo-relay
- python313Packages.obspy
- python313Packages.mmcv
- python313Packages.odc-geo
- python313Packages.odc-stac
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.ploomber-core
- python313Packages.plotnine
- python313Packages.posthog
- python313Packages.pygmt
- python313Packages.markitdown
- python313Packages.pyiceberg
- python313Packages.pygrib
- python313Packages.pyogrio
- python313Packages.pyseries
- python313Packages.pandas-stubs
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.pyvista
- python313Packages.rioxarray
- python313Packages.sagemaker-mlflow
- python313Packages.rio-tiler
- python313Packages.sphinx-llm
- python313Packages.storage3
- python313Packages.streamlit-folium
- python313Packages.pykrige
- python313Packages.shiny
- python313Packages.vtk
- python313Packages.supabase
- python314Packages.alphashape
- python313Packages.wktutils
- python314Packages.antspyx
- python314Packages.async-tiff
- python313Packages.mmengine
- python314Packages.async-geotiff
- python314Packages.cartopy
- python314Packages.databricks-sdk
- python313Packages.unstructured-inference
- python314Packages.django-bootstrap4
- python314Packages.drf-extra-fields
- python314Packages.django-bootstrap5
- python314Packages.daft
- python314Packages.bsuite
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fiona
- python314Packages.emmiai-noether
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.emerge
- python314Packages.gstools
- python314Packages.inequality
- python314Packages.earth2studio
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-aws
- python314Packages.folium
- python314Packages.great-tables
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-anthropic
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-protocol
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langchain-sail
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-chroma
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langsmith
- python314Packages.langgraph-store-mongodb
- python314Packages.libpysal
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.mapclassify
- python314Packages.lida
- python314Packages.mayavi
- python314Packages.layoutparser
- python314Packages.langchain-fireworks
- python314Packages.mlflow-skinny
- python314Packages.mlflow
- python314Packages.mlcroissant
- python314Packages.mlflow-tracing
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.nemo-relay
- python314Packages.obspy
- python314Packages.mmengine
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.pandera
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pygmt
- python314Packages.plotnine
- python314Packages.pyiceberg
- python314Packages.pygrib
- python314Packages.pyogrio
- python314Packages.markitdown
- python314Packages.pyvista
- python314Packages.rasterio
- python314Packages.pyseries
- python314Packages.rio-stac
- python314Packages.pykrige
- python314Packages.rioxarray
- python314Packages.mmcv
- python314Packages.rio-tiler
- python314Packages.storage3
- python314Packages.sphinx-llm
- python314Packages.shiny
- python314Packages.streamlit-folium
- python314Packages.vtk
- python314Packages.sagemaker-mlflow
- python314Packages.supabase
- python314Packages.wktutils
- python314Packages.unstructured-inference
- saga
- survex
- tftui
- smbcrawler
- tocpdf
- unstructured-api
- qgis-ltr
- vtk (vtk_9_5)
- vtk-dicom
- qgis
- vtkWithQt6
- vtk-full
- vtk_9_6
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

paraview
<pre>In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/fstream:198:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__filesystem/path.h:31:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/iomanip:558:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/deque:2559:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/functional:601:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/vector:314:
/nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__vector/vector.h:396:48: error: arithmetic on a pointer to an incomplete type &#x27;vtkStdString&#x27;
  396 |     return static_cast&lt;size_type&gt;(this-&gt;__end_ - this-&gt;__begin_);
      |                                   ~~~~~~~~~~~~ ^
/nix/var/nix/builds/nix-3907-2004375176/ParaView-v6.0.1/Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h:255:47: note: in instantiation of member function &#x27;std::vector&lt;vtkStdString&gt;::size&#x27; requested here
  255 |     { return static_cast&lt;int&gt;(this-&gt;CellZones.size()); }
      |                                               ^
/nix/store/wviijw4xc9d8fkblbcx08mjn7jx9yr68-vtk-9.5.2/include/vtk/vtkOStreamWrapper.h:31:7: note: forward declaration of &#x27;vtkStdString&#x27;
   31 | class vtkStdString;
      |       ^
1 error generated.
[1081/12231] Building CXX object Utilities/VisItBridge/databases/CMakeFiles/IOVisItBridge.dir/readers/OVERFLOW/avtOVERFLOWFileFormat.C.o
[1082/12231] Building CXX object Utilities/VisItBridge/databases/CMakeFiles/IOVisItBridge.dir/readers/paraDIS/paraDISCommonPluginInfo.C.o
[1083/12231] Building CXX object Utilities/VisItBridge/databases/CMakeFiles/IOVisItBridge.dir/readers/paraDIS/avtparaDISFileFormat.C.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.gdcm
<pre>      |           ^
/nix/var/nix/builds/nix-3907-2004375182/source/Source/DataStructureAndEncodingDefinition/gdcmElement.h:610:18: note: explicitly cast the pointer to silence this warning
  610 |           memcpy(internal, Internal, len);
      |                  ^
      |                  (void*)
5 warnings generated.
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestSCUValidation.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[100%] Linking CXX executable ../../bin/gdcmscu
[100%] Built target gdcmscu
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
6 errors generated.
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python313Packages.optiland
<pre>tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /nix/var/nix/builds/nix-3907-2004375164/source/tests/test_fileio/test_oslo_roundtrip.py:40: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /nix/var/nix/builds/nix-3907-2004375164/source/tests/test_fileio/test_oslo_roundtrip.py:43: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(index=2, radius=-10.0, thickness=20.0)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /nix/var/nix/builds/nix-3907-2004375164/source/tests/test_fileio/test_oslo_roundtrip.py:44: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(index=3)

tests/test_huygens_psf.py::TestHuygensPSF::test_view_invalid_projection
  /nix/var/nix/builds/nix-3907-2004375164/source/tests/test_huygens_psf.py:471: UserWarning: The PSF view has a high oversampling factor (4.13). Results may be inaccurate.
    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/physical_optics/test_propagation_precision.py::test_torch_accelerator_device_and_distance_gradient[backend=torch-mps] - TypeError: Cannot convert a MPS Tensor to float64 dtype as the MPS framewor...
= 1 failed, 11860 passed, 250 skipped, 2 xfailed, 2166 warnings in 212.03s (0:03:32) =</pre>

python314Packages.gdcm
<pre>/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/include/python3.14/abstract.h:804:24: note: &#x27;PyMapping_Size&#x27; declared here
  804 | PyAPI_FUNC(Py_ssize_t) PyMapping_Size(PyObject *o);
      |                        ^
/nix/var/nix/builds/nix-3907-2004375181/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: use of undeclared identifier &#x27;PyInt_FromLong&#x27;; did you mean &#x27;PyLong_FromLong&#x27;?
 102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
        |                     ^~~~~~~~~~~~~~
        |                     PyLong_FromLong
/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/include/python3.14/longobject.h:16:24: note: &#x27;PyLong_FromLong&#x27; declared here
   16 | PyAPI_FUNC(PyObject *) PyLong_FromLong(long);
      |                        ^
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
6 errors generated.
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python314Packages.optiland
<pre>tests/nonsequential/test_nsq_convert_fidelity.py::TestFidelityWithCoating::test_ar_coated_singlet_flux_matches_expected_transmission
  /nix/var/nix/builds/nix-3907-2004375167/source/tests/nonsequential/test_nsq_convert_fidelity.py:247: DeprecationWarning: Optic.set_field_type is deprecated and will be removed in v0.7.0; use optic.fields.set_type() instead.
    optic.set_field_type(field_type=&quot;angle&quot;)

tests/nonsequential/test_nsq_convert_fidelity.py::TestFidelityWithCoating::test_ar_coated_singlet_flux_matches_expected_transmission
  /nix/var/nix/builds/nix-3907-2004375167/source/tests/nonsequential/test_nsq_convert_fidelity.py:248: DeprecationWarning: Optic.add_field is deprecated and will be removed in v0.7.0; use optic.fields.add() instead.
    optic.add_field(y=0.0)

tests/nonsequential/test_nsq_convert_fidelity.py::TestFidelityWithCoating::test_ar_coated_singlet_flux_matches_expected_transmission
  /nix/var/nix/builds/nix-3907-2004375167/source/tests/nonsequential/test_nsq_convert_fidelity.py:249: DeprecationWarning: Optic.add_wavelength is deprecated and will be removed in v0.7.0; use optic.wavelengths.add() instead.
    optic.add_wavelength(value=0.55, is_primary=True)

tests/test_huygens_psf.py::TestHuygensPSF::test_view_invalid_projection
  /nix/var/nix/builds/nix-3907-2004375167/source/tests/test_huygens_psf.py:471: UserWarning: The PSF view has a high oversampling factor (4.13). Results may be inaccurate.
    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/physical_optics/test_propagation_precision.py::test_torch_accelerator_device_and_distance_gradient[backend=torch-mps] - TypeError: Cannot convert a MPS Tensor to float64 dtype as the MPS framewor...
= 1 failed, 11860 passed, 250 skipped, 2 xfailed, 2124 warnings in 207.54s (0:03:27) =</pre>
