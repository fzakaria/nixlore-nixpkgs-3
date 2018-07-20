From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.4.1 -> 5.5.2
Date: Fri, 20 Jul 2018 08:14:48 +0000
Message-ID: <43786.c406524183@nixpkgs.nixlore.dev>
In-Reply-To: <43786@nixpkgs.nixlore.dev>
References: <43786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43786#issuecomment-406524183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43786&attempt_id=ddec287b-ace7-4f62-8100-27c4ae339659)

Attempted: paraview

Partial log (click to expand)
```
[  2%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageThreshold.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageTranslateExtent.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageWrapPad.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkRTAnalyticSource.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageResize.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageBSplineCoefficients.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageStencilData.cxx.o
[  3%] Building CXX object VTK/Imaging/Core/CMakeFiles/vtkImagingCore.dir/vtkImageStencilAlgorithm.cxx.o
building of '/nix/store/njai8nwy1wvvvzjdksaa1dxmg8kr8x84-paraview-5.5.2.drv' timed out after 3600 seconds
error: build of '/nix/store/njai8nwy1wvvvzjdksaa1dxmg8kr8x84-paraview-5.5.2.drv' failed
```
