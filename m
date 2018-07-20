From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.4.1 -> 5.5.2
Date: Fri, 20 Jul 2018 08:47:43 +0000
Message-ID: <43786.c406533050@nixpkgs.nixlore.dev>
In-Reply-To: <43786@nixpkgs.nixlore.dev>
References: <43786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43786#issuecomment-406533050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43786&attempt_id=b811c3ef-9bb8-4f77-866a-90ddad8e7396)

Attempted: paraview

Partial log (click to expand)
```
[ 28%] Linking CXX static library ../../lib/libvtkPVVTKExtensionsPointsCS-pv5.5.a
[ 28%] Built target vtkPVVTKExtensionsPointsCS
[ 28%] Building CXX object VTK/Filters/General/CMakeFiles/vtkFiltersGeneral.dir/vtkQuadraturePointsGenerator.cxx.o
[ 28%] Building CXX object VTK/Filters/General/CMakeFiles/vtkFiltersGeneral.dir/vtkQuadratureSchemeDictionaryGenerator.cxx.o
[ 28%] Building CXX object Wrapping/ClientServer/CMakeFiles/vtkFiltersCoreCS.dir/vtkArrayCalculatorClientServer.cxx.o
[ 28%] Building CXX object VTK/Filters/General/CMakeFiles/vtkFiltersGeneral.dir/vtkRandomAttributeGenerator.cxx.o
[ 28%] Building CXX object VTK/Filters/General/CMakeFiles/vtkFiltersGeneral.dir/vtkRectilinearGridClip.cxx.o
[ 28%] Building CXX object VTK/Filters/General/CMakeFiles/vtkFiltersGeneral.dir/vtkQuantizePolyDataPoints.cxx.o
building of '/nix/store/h56niqm6dfas0pa3xxcdadk2n1dz3cia-paraview-5.5.2.drv' timed out after 3600 seconds
error: build of '/nix/store/h56niqm6dfas0pa3xxcdadk2n1dz3cia-paraview-5.5.2.drv' failed
```
