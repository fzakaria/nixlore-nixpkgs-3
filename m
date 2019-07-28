From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: libcuda not discovered.
Date: Sun, 28 Jul 2019 17:47:18 +0000
Message-ID: <65515.c515781678@nixpkgs.nixlore.dev>
In-Reply-To: <65515@nixpkgs.nixlore.dev>
References: <65515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65515#issuecomment-515781678
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcuda.so.1 does appear to be in the correct directory
```
% ls /var/run/opengl-driver/lib/                              ~/brood/src/ml
libcuda.so                     libnvidia-compiler.so                libnvidia-ifr.so
libcuda.so.1                   libnvidia-compiler.so.1              libnvidia-ifr.so.1
libcuda.so.430.34              libnvidia-compiler.so.430.34         libnvidia-ifr.so.430.34
libEGL_nvidia.so               libnvidia-eglcore.so                 libnvidia-ml.so
libEGL_nvidia.so.0             libnvidia-eglcore.so.1               libnvidia-ml.so.1
libEGL_nvidia.so.430.34        libnvidia-eglcore.so.430.34          libnvidia-ml.so.430.34
libGLESv1_CM_nvidia.so         libnvidia-egl-wayland.so             libnvidia-opencl.so
libGLESv1_CM_nvidia.so.1       libnvidia-egl-wayland.so.1           libnvidia-opencl.so.1
libGLESv1_CM_nvidia.so.430.34  libnvidia-egl-wayland.so.1.1.2       libnvidia-opencl.so.430.34
libGLESv2_nvidia.so            libnvidia-encode.so                  libnvidia-opticalflow.so
libGLESv2_nvidia.so.1          libnvidia-encode.so.1                libnvidia-opticalflow.so.1
libGLESv2_nvidia.so.430.34     libnvidia-encode.so.430.34           libnvidia-opticalflow.so.430.34
libGLX_nvidia.so               libnvidia-fatbinaryloader.so         libnvidia-ptxjitcompiler.so
libGLX_nvidia.so.0             libnvidia-fatbinaryloader.so.1       libnvidia-ptxjitcompiler.so.1
libGLX_nvidia.so.430.34        libnvidia-fatbinaryloader.so.430.34  libnvidia-ptxjitcompiler.so.430.34
libglxserver_nvidia.so         libnvidia-fbc.so                     libnvidia-rtcore.so
libglxserver_nvidia.so.1       libnvidia-fbc.so.1                   libnvidia-rtcore.so.1
libglxserver_nvidia.so.430.34  libnvidia-fbc.so.430.34              libnvidia-rtcore.so.430.34
libnvcuvid.so                  libnvidia-glcore.so                  libnvidia-tls.so
libnvcuvid.so.1                libnvidia-glcore.so.1                libnvidia-tls.so.1
libnvcuvid.so.430.34           libnvidia-glcore.so.430.34           libnvidia-tls.so.430.34
libnvidia-cbl.so               libnvidia-glsi.so                    libnvoptix.so
libnvidia-cbl.so.1             libnvidia-glsi.so.1                  libnvoptix.so.1
libnvidia-cbl.so.430.34        libnvidia-glsi.so.430.34             libnvoptix.so.430.34
libnvidia-cfg.so               libnvidia-glvkspirv.so               vdpau
libnvidia-cfg.so.1             libnvidia-glvkspirv.so.1
libnvidia-cfg.so.430.34        libnvidia-glvkspirv.so.430.34
```
