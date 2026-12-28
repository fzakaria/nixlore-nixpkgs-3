From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumps: 5.9.1 -> 5.9.2, ezminc: 2.2.00-unstable-2023-10-06 -> 2.2.00-unstable-2025-05-06, castxml: 0.7.0 -> 0.9.1
Date: Mon, 28 Dec 2026 22:12:37 +0000
Message-ID: <608518.c8165975517@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518#issuecomment-8165975517
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228221237.h-izpgoc7qQhBEyj4xf7bxYIB_5FiVkxbFyiQs65utY@z>

Remaining failures are unrelated, exists in hydra, and/or are already taken care of in other open PRs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608518`
Commit: `93377c0e3f342d46aa7f64555d1fa6c92c1f356c`

---
### `x86_64-linux`

  ❌ 23 packages failed to build:

- or-tools
- python314Packages.dicom2nifti
- openroad
- librelane
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.mayavi
- python314Packages.python-csxcad
- python315Packages.dicom2nifti
- python315Packages.gdcm
- python314Packages.ngff-zarr
- python315Packages.petsc4py
- python315Packages.petsctools
- python314Packages.ortools
- python315Packages.itk
- python314Packages.slothy
- slothy
- python315Packages.slepc4py
- python315Packages.python-csxcad
- python314Packages.multiscale-spatial-image
- vtk_9_6

  ✅ 124 packages built:

- castxml
- aligator
- dartsim
- bonmin
- dolfinx
- elmerfem
- casadi
- c3d
- csxcad
- exhibit
- gdcm
- getdp
- freecad
- f3d
- crocoddyl
- ants
- appcsxcad
- elastix
- cloudcompare
- bambuddy
- ezminc
- howdy
- ipopt
- itk (itk_5)
- itk_5_2
- haskellPackages.casadi-bindings-internal
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- mumps
- mumps-mpi
- ndcurves
- ns-3
- octavePackages.dicom
- openems
- openfoam
- gnuradioPackages.lora_sdr
- openturns
- gnuradioPackages.osmosdr
- gnuradioPackages.bladeRF
- otb
- pagmo2
- paraview
- parmmg
- pcl
- petsc
- pflotran
- precice
- python314Packages.aerosandbox
- python314Packages.aligator
- gnuradioPackages.gr-difi
- pinocchio
- python314Packages.crocoddyl
- python314Packages.cyipopt
- python314Packages.dartsim
- python314Packages.antspyx
- python314Packages.emsutil
- python314Packages.example-robot-data
- python314Packages.emerge
- python314Packages.fast-simplification
- optiland
- python314Packages.f3d
- python314Packages.emmiai-noether
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.casadi
- python314Packages.neuralfoil
- python314Packages.ndcurves
- python314Packages.opencv4Full
- python314Packages.gstools
- python314Packages.optiland
- python314Packages.openturns
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pinocchio
- python314Packages.pygccxml
- python314Packages.napari-nifti
- python314Packages.mim-solvers
- python314Packages.pyotb
- python314Packages.pyprecice
- python314Packages.pyradiomics
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.pygmo
- python314Packages.slepc4py
- gnuradioPackages.fosphor
- python314Packages.tsid
- gnss-sdr
- python314Packages.torchio
- python315Packages.casadi
- python315Packages.dartsim
- python315Packages.cyipopt
- python315Packages.f3d
- python315Packages.example-robot-data
- python315Packages.medpy
- python315Packages.napari-nifti
- python315Packages.ndcurves
- python315Packages.pinocchio
- gnuradio
- gr-dect2
- python314Packages.vtk
- python315Packages.medvol
- python314Packages.pykrige
- qcsxcad
- python315Packages.tsid
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- rtabmap
- toppra
- slepc
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- trunk-recorder
- python315Packages.pyotb
- python315Packages.simpleitk
- python315Packages.pygccxml
- qradiolink
- therion

---

Error logs: `x86_64-linux`

or-tools
<pre>	 43 - cxx_sat_2d_rectangle_presolve_test (Disabled)
	 57 - cxx_sat_cp_model_presolve_random_test (Disabled)
	 58 - cxx_sat_cp_model_presolve_test (Disabled)
	 59 - cxx_sat_cp_model_search_test (Disabled)
	 82 - cxx_sat_integer_expr_test (Disabled)
	157 - cxx_math_opt_cpp_model_test (Disabled)
	166 - cxx_math_opt_cpp_variable_and_expressions_test (Disabled)
	189 - cxx_math_opt_solvers_gscip_solver_test (Disabled)
	191 - cxx_math_opt_solvers_cp_sat_solver_test (Disabled)
	195 - cxx_math_opt_solvers_highs_solver_test (Disabled)

The following tests FAILED:
	202 - python_linear_solver_model_builder_test (SEGFAULT)
	204 - python_pdlp_pdlp_test (SEGFAULT)
	209 - python_scheduling_rcpsp_test (SEGFAULT)
	210 - python_set_cover_set_cover_test (SEGFAULT)
	346 - python_pdlp_simple_pdlp_program (Failed)
	611 - bzl_py_example_rcpsp_sat_c1510_1_py_test (Failed)
	612 - bzl_py_example_rcpsp_sat_j301_1_py_test (Failed)
Errors while running CTest</pre>

python314Packages.gdcm
<pre>[ 98%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestImageConverter.cxx.o
[ 98%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestJPEGCodec.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestRAWCodec.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestDICOMDIR.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestWaveform.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestFiducials.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestEncapsulatedDocument.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSpectroscopy.cxx.o
[ 99%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter.cxx.o
[ 99%] Built target gdcmMEXDTests
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter2.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestImageChangeTransferSyntax5.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestUIDGenerator2.cxx.o
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:79: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2738: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Linking CXX executable ../../../../bin/gdcmMSFFTests
[100%] Built target gdcmMSFFTests
make: *** [Makefile:166: all] Error 2</pre>

python314Packages.itk
<pre>[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/opt/lbfgs.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/opt/lbfgsb.c.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrBase.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrDense.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrBase.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrDense.cxx.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/datapac/camsun.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/simpson.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/trapezod.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spBuild.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spAllocate.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spFactor.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spSolve.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spUtils.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spOutput.c.o
[ 11%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkv3p_netlib-5.4.so
[ 11%] Built target itkv3p_netlib
[ 11%] Linking CXX static library ../../../../../../nix/store/rp6djmwdvjfmaf0g4ww6d0ipfj24w06y-itk-5.4.8/lib/libitkgtest-5.4.a
[ 11%] Built target gtest
make: *** [Makefile:156: all] Error 2</pre>

python314Packages.fenics-dolfinx
<pre>FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
===== 44 failed, 3046 passed, 90 skipped, 27 xfailed in 722.26s (0:12:02) ======</pre>

python314Packages.firedrake
<pre>E   ImportError: /nix/store/zsh1qjv9fwiiy0j4y7ndck0g2rmk4i97-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.07s
ERROR: found no collectors for /nix/store/zsh1qjv9fwiiy0j4y7ndck0g2rmk4i97-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/zsh1qjv9fwiiy0j4y7ndck0g2rmk4i97-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/zsh1qjv9fwiiy0j4y7ndck0g2rmk4i97-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zsh1qjv9fwiiy0j4y7ndck0g2rmk4i97-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python314Packages.mayavi
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/i2y6ng16v7dq81ibg0235hnw8n7c6zw1-python3.14-mayavi-4.9.0/bin/tvtk_doc&#x27;...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/i2y6ng16v7dq81ibg0235hnw8n7c6zw1-python3.14-mayavi-4.9.0/bin/mayavi2&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mayavi
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;mayavi&#x27; derivation has version &#x27;4.9.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.python-csxcad
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for python-csxcad
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python315Packages.gdcm
<pre>[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_ImageCodec_GetDimensions(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: &#x27;PyInt_FromLong&#x27; was not declared in this scope; did you mean &#x27;PyLong_FromLong&#x27;?
102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter2.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestImageChangeTransferSyntax5.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestUIDGenerator2.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
[100%] Linking CXX executable ../../../../bin/gdcmMSFFTests
[100%] Built target gdcmMSFFTests
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:79: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2738: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

python315Packages.petsc4py
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/binding/petsc4py/test/test_mat_py.py&quot;, line 325, in setUp
    self.assertEqual(getrefcount(context), 3)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 2 != 3

======================================================================
FAIL: testZeroEntries (test_mat_py.TestScaledIdentity.testZeroEntries)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/binding/petsc4py/test/test_mat_py.py&quot;, line 325, in setUp
    self.assertEqual(getrefcount(context), 3)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 2 != 3

----------------------------------------------------------------------
Ran 6456 tests in 17.223s

FAILED (failures=49)</pre>

python315Packages.itk
<pre>[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/opt/lbfgs.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/opt/lbfgsb.c.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrBase.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrDense.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrBase.cxx.o
[ 10%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrDense.cxx.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/datapac/camsun.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/simpson.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/trapezod.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spAllocate.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spBuild.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spFactor.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spSolve.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spUtils.c.o
[ 10%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spOutput.c.o
[ 11%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkv3p_netlib-5.4.so
[ 11%] Built target itkv3p_netlib
[ 11%] Linking CXX static library ../../../../../../nix/store/6hfi7pzcnnwv58slk15w22vpj94gzi8l-itk-5.4.8/lib/libitkgtest-5.4.a
[ 11%] Built target gtest
make: *** [Makefile:156: all] Error 2</pre>

vtk_9_6
<pre>[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_var_multi_time.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_name.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_names.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_param.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_threadsafe.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_update.c.o
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_threadsafe.c:9:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
    9 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_utils.c.o
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_utils.c:14:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
   14 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
[  6%] Linking C shared library ../../../lib/libvtkexodusII.so
[  6%] Built target exodusII
[  6%] Linking CXX shared library ../../../lib/libvtkscn.so
[  6%] Built target scn
make: *** [Makefile:136: all] Error 2</pre>
