From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Fri, 13 Apr 2018 16:14:56 +0000
Message-ID: <38906.c381185979@nixpkgs.nixlore.dev>
In-Reply-To: <38906@nixpkgs.nixlore.dev>
References: <38906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38906#issuecomment-381185979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38906&attempt_id=74751f34-0846-4d83-a5ab-3d9edb22f3ae)

Attempted: tribler

Partial log (click to expand)
```
cannot build derivation '/nix/store/xgx8x4rvq3pkxgrya64xdx68dpi4rfkv-vlc-2.2.8.drv': 1 dependencies couldn't be built
building of '/nix/store/g9ccyb85m5kxbfb3gy26840d90qxsf9k-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
g++ -c -pipe -DNDEBUG -DQT_IMAGE_DECODERS -DRAPIDJSON_HAS_STDSTRING=1 -DMBGL_USE_GLES2 -D__QT__ -O3 -ftemplate-depth=1024 -fvisibility-inlines-hidden -fvisibility=hidden -DMBGL_VERSION_REV=\"qt-v1.2.0\" -O2 -fPIC -std=c++1z -w -D_REENTRANT -fvisibility=hidden -fvisibility-inlines-hidden -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_DEBUG -DQT_NETWORK_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I. -Ideps/boost/1.62.0 -Ideps/boost/1.62.0/include -Ideps/cheap-ruler/2.5.3 -Ideps/cheap-ruler/2.5.3/include -Ideps/earcut/0.12.4 -Ideps/earcut/0.12.4/include -Ideps/geojson/0.4.2 -Ideps/geojson/0.4.2/include -Ideps/geojsonvt/6.3.0 -Ideps/geojsonvt/6.3.0/include -Ideps/geometry/0.9.2 -Ideps/geometry/0.9.2/include -Ideps/kdbush/0.1.1-1 -Ideps/kdbush/0.1.1-1/include -Ideps/pixelmatch/0.10.0 -Ideps/pixelmatch/0.10.0/include -Ideps/polylabel/1.0.3 -Ideps/polylabel/1.0.3/include -Ideps/protozero/1.5.2 -Ideps/protozero/1.5.2/include -Ideps/rapidjson/1.1.0 -Ideps/rapidjson/1.1.0/include -Ideps/shelf-pack/2.1.1 -Ideps/shelf-pack/2.1.1/include -Ideps/supercluster/0.2.2 -Ideps/supercluster/0.2.2/include -Ideps/unique_resource/cba309e -Ideps/unique_resource/cba309e/include -Ideps/variant/1.1.4 -Ideps/variant/1.1.4/include -Ideps/vector-tile/1.0.0-rc7 -Ideps/vector-tile/1.0.0-rc7/include -Ideps/wagyu/0.4.3 -Ideps/wagyu/0.4.3/include -Iinclude -Iplatform/default -Iplatform/qt -Iplatform/qt/include -Isrc -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtNetwork/5.10.1 -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtNetwork/5.10.1/QtNetwork -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtGui/5.10.1 -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtGui/5.10.1/QtGui -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtSql/5.10.1 -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtSql/5.10.1/QtSql -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtCore/5.10.1 -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtCore/5.10.1/QtCore -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtNetwork -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtGui -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtSql -isystem /nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/include/QtCore -I.moc -I/nix/store/gjx0451k3vnz8f11dpq56955f3kwyfxx-mesa-noglu-17.3.8-dev/include -I/nix/store/9q9k8wavyz3p75jcj3k8vryg7kmcfn11-qtbase-5.10.1-dev/mkspecs/linux-g++ -o .obj/src/mbgl/renderer/layers/render_raster_layer.o src/mbgl/renderer/layers/render_raster_layer.cpp
building of '/nix/store/42gxvqyl54jbnq8ajpzfhwkr0cvzd028-qtlocation-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gs4z9dj4aamvahyd7szdvk6ffzpcmsi3-python2.7-meliae-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ckxs2jh3h3yqwyy972lg6b8rba75bp2b-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w9f26x99dw1ldqf61dvx7gqdm8s7sfy1-qtwebkit-5.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zyzfbfqzicb5578fvjgznldx41wvsd7h-python2.7-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jqlh3qmjaqixfcwh9fb1c9igpmdc8z7m-tribler-7.0.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jqlh3qmjaqixfcwh9fb1c9igpmdc8z7m-tribler-7.0.2.drv' failed
```
