From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] ty: 1.4.0 -> 1.5.0
Date: Fri, 18 Dec 2026 14:28:40 +0000
Message-ID: <604200.c7843344801@nixpkgs.nixlore.dev>
In-Reply-To: <604200@nixpkgs.nixlore.dev>
References: <604200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604200#issuecomment-7843344801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604200`
Commit: `f5acfafcc84695f969398e1588c6089127f97616`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- nixosTests.simple-container
- python313Packages.ouster-sdk

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- python313Packages.declinate
- python314Packages.declinate
- python313Packages.ty
- python314Packages.ty
- nixos-test-driver
- python314Packages.rosbags
- python314Packages.ouster-sdk
- ty
- vscode-extensions.astral-sh.ty
- ouster-cli
- python313Packages.rosbags
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 16 packages built:

- python314Packages.ty
- python314Packages.declinate
- python313Packages.ty
- python313Packages.declinate
- ty
- vscode-extensions.astral-sh.ty
- python313Packages.rosbags
- python314Packages.rosbags
- python314Packages.ouster-sdk
- ouster-cli
- nixos-test-driver
- python313Packages.ouster-sdk
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- ouster-cli
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk

  ✅ 9 packages built:

- ty
- python314Packages.ty
- python314Packages.declinate
- vscode-extensions.astral-sh.ty
- python313Packages.ty
- python313Packages.declinate
- python313Packages.rosbags
- python314Packages.rosbags
- nixos-test-driver

---

python313Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

---

Error logs: `aarch64-darwin`

ouster-cli
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

python314Packages.ouster-sdk
<pre>copying src/cpp/mapping/_mapping_registration.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/mapping
copying src/cpp/mapping/_mapping_slam.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/mapping
creating build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/client.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/client_common.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/client_common.h -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/data.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/field.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/frame_ops.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/frame_set_source.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/lidar_frame.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/main.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/misc.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/object.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/packet.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/pose.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/processing.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
copying src/cpp/client/zone_monitor.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-314/cpp/client
running build_ext
CMake: Env: {&#x27;SHELL&#x27;: &#x27;/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash&#x27;, &#x27;OUSTER_SDK_BUILD_JOBS&#x27;: &#x27;4&#x27;, &#x27;NIX_BUILD_CORES&#x27;: &#x27;4&#x27;, &#x27;NIX_BINTOOLS_WRAPPER_TARGET_HOST_arm64_apple_darwin&#x27;: &#x27;1&#x27;, &#x27;PKG_CONFIG_PATH&#x27;: &#x27;/nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1/share/pkgconfig:/nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1/lib/pkgconfig:/nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1/lib/pkgconfig:/nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev/lib/pkgconfig:/nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev/lib/pkgconfig:/nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev/lib/pkgconfig:/nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev/lib/pkgconfig:/nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev/lib/pkgconfig:/nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev/lib/pkgconfig:/nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev/lib/pkgconfig:/nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev/lib/pkgconfig:/nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev/lib/pkgconfig:/nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev/lib/pkgconfig:/nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev/lib/pkgconfig:/nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev/share/pkgconfig:/nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev/lib/pkgconfig:/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/lib/pkgconfig:/nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev/lib/pkgconfig:/nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7/lib/pkgconfig:/nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev/lib/pkgconfig:/nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5/lib/pkgconfig:/nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev/lib/pkgconfig:/nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev/lib/pkgconfig:/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/lib/pkgconfig:/nix/store/35yni30qlcrvvn3849g0xahb42v4ldl4-python3.14-numpy-2.5.4/lib/pkgconfig&#x27;, &#x27;PYTHONNOUSERSITE&#x27;: &#x27;true&#x27;, &#x27;shell&#x27;: &#x27;/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash&#x27;, &#x27;PYTHONHASHSEED&#x27;: &#x27;0&#x27;, &#x27;STRINGS&#x27;: &#x27;strings&#x27;, &#x27;NIX_MAIN_PROGRAM&#x27;: &#x27;ouster-cli&#x27;, &#x27;OUSTER_SDK_CMAKE_ARGS&#x27;: &#x27;-DFLATBUFFERS_FLATC_EXECUTABLE:STRING=/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/bin/flatc&#x27;, &#x27;CMAKE_INCLUDE_PATH&#x27;: &#x27;/nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include:/nix/store/4gzrk8d5gx9fijkzn7xpjf4qymmr9mid-compiler-rt-libc-21.1.8-dev/include:/nix/store/2sbddd3x99964y12d0q2nlprfa95awgf-ceres-solver-2.2.0-dev/include:/nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1/include:/nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1/include:/nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1/include:/nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev/include:/nix/store/w0ysf8ca1vrfjwnd8yjf53h01rj81khp-metis-5.2.1/include:/nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev/include:/nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev/include:/nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev/include:/nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev/include:/nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev/include:/nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev/include:/nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev/include:/nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev/include:/nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev/include:/nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev/include:/nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev/include:/nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev/include:/nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev/include:/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/include:/nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev/include:/nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7/include:/nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev/include:/nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5/include:/nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev/include:/nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev/include:/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/include:/nix/store/35yni30qlcrvvn3849g0xahb42v4ldl4-python3.14-numpy-2.5.4/include:/nix/store/5cpk0v8qcnxj34qjbk83cv0wxpzw0dq2-libiconv-115.100.1-dev/include:/nix/store/ql8i7b7dvjcmga441wsjrdavdwn8skvd-libresolv-96-dev/include:/nix/store/zhkiivanz7762k9gir116n17liab2m9v-libsbuf-14.1.0-dev/include&#x27;, &#x27;MACOSX_DEPLOYMENT_TARGET&#x27;: &#x27;14.0&#x27;, &#x27;PWD&#x27;: &#x27;/nix/var/nix/builds/nix-96893-2044606452/source/python&#x27;, &#x27;SOURCE_DATE_EPOCH&#x27;: &#x27;315619200&#x27;, &#x27;SDKROOT&#x27;: &#x27;/nix/store/xz4jjmhpnz9dmpd6hrjjxv6jway7dsh5-apple-sdk-14.4/Platforms/M</pre>

python313Packages.ouster-sdk
<pre>copying src/cpp/mapping/_mapping_registration.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/mapping
copying src/cpp/mapping/_mapping_slam.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/mapping
creating build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/client.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/client_common.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/client_common.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/data.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/field.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/frame_ops.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/frame_set_source.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/lidar_frame.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/main.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/misc.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/object.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/packet.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/pose.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/processing.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
copying src/cpp/client/zone_monitor.cpp -&gt; build/lib.macosx-14.0-arm64-cpython-313/cpp/client
running build_ext
CMake: Env: {&#x27;SHELL&#x27;: &#x27;/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash&#x27;, &#x27;OUSTER_SDK_BUILD_JOBS&#x27;: &#x27;4&#x27;, &#x27;NIX_BUILD_CORES&#x27;: &#x27;4&#x27;, &#x27;NIX_BINTOOLS_WRAPPER_TARGET_HOST_arm64_apple_darwin&#x27;: &#x27;1&#x27;, &#x27;PKG_CONFIG_PATH&#x27;: &#x27;/nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1/share/pkgconfig:/nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1/lib/pkgconfig:/nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1/lib/pkgconfig:/nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev/lib/pkgconfig:/nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev/lib/pkgconfig:/nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev/lib/pkgconfig:/nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev/lib/pkgconfig:/nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev/lib/pkgconfig:/nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev/lib/pkgconfig:/nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev/lib/pkgconfig:/nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev/lib/pkgconfig:/nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev/lib/pkgconfig:/nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev/lib/pkgconfig:/nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev/lib/pkgconfig:/nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev/share/pkgconfig:/nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev/lib/pkgconfig:/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/lib/pkgconfig:/nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev/lib/pkgconfig:/nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7/lib/pkgconfig:/nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev/lib/pkgconfig:/nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5/lib/pkgconfig:/nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev/lib/pkgconfig:/nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev/lib/pkgconfig:/nix/store/3lbw3f3wf5nyyn70mmrk2xf5z9drj5wq-python3-3.13.18/lib/pkgconfig:/nix/store/dxbaf2dvdw9zvhvqhqjdgi547wczmlpg-python3.13-numpy-2.5.4/lib/pkgconfig&#x27;, &#x27;PYTHONNOUSERSITE&#x27;: &#x27;true&#x27;, &#x27;shell&#x27;: &#x27;/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash&#x27;, &#x27;PYTHONHASHSEED&#x27;: &#x27;0&#x27;, &#x27;STRINGS&#x27;: &#x27;strings&#x27;, &#x27;NIX_MAIN_PROGRAM&#x27;: &#x27;ouster-cli&#x27;, &#x27;OUSTER_SDK_CMAKE_ARGS&#x27;: &#x27;-DFLATBUFFERS_FLATC_EXECUTABLE:STRING=/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/bin/flatc&#x27;, &#x27;CMAKE_INCLUDE_PATH&#x27;: &#x27;/nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include:/nix/store/4gzrk8d5gx9fijkzn7xpjf4qymmr9mid-compiler-rt-libc-21.1.8-dev/include:/nix/store/2sbddd3x99964y12d0q2nlprfa95awgf-ceres-solver-2.2.0-dev/include:/nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1/include:/nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1/include:/nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1/include:/nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev/include:/nix/store/w0ysf8ca1vrfjwnd8yjf53h01rj81khp-metis-5.2.1/include:/nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev/include:/nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev/include:/nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev/include:/nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev/include:/nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev/include:/nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev/include:/nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev/include:/nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev/include:/nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev/include:/nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev/include:/nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev/include:/nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev/include:/nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev/include:/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/include:/nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev/include:/nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7/include:/nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev/include:/nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5/include:/nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev/include:/nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev/include:/nix/store/3lbw3f3wf5nyyn70mmrk2xf5z9drj5wq-python3-3.13.18/include:/nix/store/dxbaf2dvdw9zvhvqhqjdgi547wczmlpg-python3.13-numpy-2.5.4/include:/nix/store/5cpk0v8qcnxj34qjbk83cv0wxpzw0dq2-libiconv-115.100.1-dev/include:/nix/store/ql8i7b7dvjcmga441wsjrdavdwn8skvd-libresolv-96-dev/include:/nix/store/zhkiivanz7762k9gir116n17liab2m9v-libsbuf-14.1.0-dev/include&#x27;, &#x27;MACOSX_DEPLOYMENT_TARGET&#x27;: &#x27;14.0&#x27;, &#x27;PWD&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571/source/python&#x27;, &#x27;SOURCE_DATE_EPOCH&#x27;: &#x27;315619200&#x27;, &#x27;SDKROOT&#x27;: &#x27;/nix/store/xz4jjmhpnz9dmpd6hrjjxv6jway7dsh5-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk&#x27;, &#x27;NIX_ENFORCE_NO_NATIVE&#x27;: &#x27;1&#x27;, &#x27;NIX_CC_WRAPPER_TARGET_HOST_arm64_apple_darwin&#x27;: &#x27;1&#x27;, &#x27;CXX&#x27;: &#x27;clang++&#x27;, &#x27;NIX_APPLE_SDK_VERSION&#x27;: &#x27;140400&#x27;, &#x27;SYSTEM_CERTIFICATE_PATH&#x27;: &#x27;/nix/store/x0m1rl5rkgl8g3gnykl266wr4k9amdga-nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt&#x27;, &#x27;TEMPDIR&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571&#x27;, &#x27;TZ&#x27;: &#x27;UTC&#x27;, &#x27;HOME&#x27;: &#x27;/homeless-shelter&#x27;, &#x27;NIX_BINTOOLS&#x27;: &#x27;/nix/store/xsi27y3r2qfhrgqcf0kzy4qrypn33x73-cctools-binutils-darwin-wrapper-1010.6&#x27;, &#x27;LANG&#x27;: &#x27;en_US.UTF-8&#x27;, &#x27;GZIP_NO_TIMESTAMPS&#x27;: &#x27;1&#x27;, &#x27;NIX_DONT_SET_RPATH&#x27;: &#x27;1&#x27;, &#x27;NIX_PKG_CONFIG_WRAPPER_TARGET_HOST_arm64_apple_darwin&#x27;: &#x27;1&#x27;, &#x27;NIX_SSL_CERT_FILE&#x27;: &#x27;/nix/store/x0m1rl5rkgl8g3gnykl266wr4k9amdga-nss-cacert-3.131.1/etc/ssl/certs/ca-bundle.crt&#x27;, &#x27;LD_DYLD_PATH&#x27;: &#x27;/usr/lib/dyld&#x27;, &#x27;NIX_STORE&#x27;: &#x27;/nix/store&#x27;, &#x27;TMPDIR&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571&#x27;, &#x27;NIX_ATTRS_JSON_FILE&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571/.attrs.json&#x27;, &#x27;LD&#x27;: &#x27;ld&#x27;, &#x27;NIX_ENFORCE_PURITY&#x27;: &#x27;1&#x27;, &#x27;NIX_LOG_FD&#x27;: &#x27;2&#x27;, &#x27;NIX_DONT_SET_RPATH_FOR_BUILD&#x27;: &#x27;1&#x27;, &#x27;PYTHONPATH&#x27;: &#x27;/nix/store/3lbw3f3wf5nyyn70mmrk2xf5z9drj5wq-python3-3.13.18/lib/python3.13/site-packages:/nix/store/a96155yvi0lms27v00qbb6nljcwbqanb-python3.13-wheel-0.47.0/lib/python3.13/site-packages:/nix/store/76xbirmq9d42g8za1jd542wya60ixjqn-python3.13-packaging-26.3/lib/python3.13/site-packages:/nix/store/a6m5gq5rm7yhgdmhfx423r37w5n6nicb-python3.13-installer-1.0.1/lib/python3.13/site-packages:/nix/store/xdpgdmxd7rshihndryac5cl43rmp91p3-python3.13-setuptools-83.0.0/lib/python3.13/site-packages:/nix/store/vm400cflg1wrm1pzcprf1wsn1y6yi3h3-python3.13-nanobind-2.13.0/lib/python3.13/site-packages:/nix/store/dxbaf2dvdw9zvhvqhqjdgi547wczmlpg-python3.13-numpy-2.5.4/lib/python3.13/site-packages:/nix/store/vipz0hmvw7bqj1gnj8ap0jv6fziz8jzs-python3.13-typing-extensions-4.16.0/lib/python3.13/site-packages:/nix/store/kg5w9ab6b2ivrq86rknbdq2fhj2vvn0a-python3.13-pytest-9.1.1/lib/python3.13/site-packages:/nix/store/7k2q9np6jyg6ii50aaj3jb80ksznz04b-python3.13-iniconfig-2.3.0/lib/python3.13/site-packages:/nix/store/1dxsbs67dl85fx5m3xp17y8xzj3i60ha-python3.13-pluggy-1.7.0/lib/python3.13/site-packages:/nix/store/xys9dk4839g18vlj41q8adn6ry3l6a0v-python3.13-pygments-2.21.0/lib/python3.13/site-packages:/nix/store/6gbmr5nkbq3s16m11l3n3sm11wkf496m-python3.13-pytest-asyncio-1.4.1.post1/lib/python3.13/site-packages:/nix/store/3hwx0qjs840ny8ssnx4q4dc8fy2vvg88-python3.13-click-8.5.1/lib/python3.13/site-packages:/nix/store/40ng9jmwpgb4kr8iyjizkwbvirgs31ks-python3.13-flask-3.1.3/lib/python3.13/site-packages:/nix/store/nycn5v0n98dnhafz34k512425mgzq1ir-python3.13-blinker-1.9.0/lib/python3.13/site-packages:/nix/store/vri10fkanyn6ngcswgxnd3469g42c8bb-python3.13-itsdangerous-2.2.0/lib/python3.13/site-packages:/nix/store/kpis4jvsshhz733q9jkw3mdcllq5dby8-python3.13-jinja2-3.1.6/lib/python3.13/site-packages:/nix/store/mi3fp4y6krrg9dcq8ww3bgjcdrpkxh4c-python3.13-markupsafe-3.0.4/lib/python3.13/site-packages:/nix/store/1pwz29wiigg2yc4xbz7hxzh4lnzm7hi7-python3.13-werkzeug-3.1.9/lib/python3.13/site-packages:/nix/store/ja75n6ps99fd2skk4i7b235xz9d6y8rw-python3.13-laspy-2.7.0/lib/python3.13/site-packages:/nix/store/j70rw0xsbdjkbgfbagn85zq0jch56iwf-python3.13-laszip-0.3.0/lib/python3.13/site-packages:/nix/store/g9iyp7px2abysl9gihycn6q2rm6fywsn-python3.13-lazrs-0.9.0/lib/python3.13/site-packages:/nix/store/sxxjz1f1lhvany3a221rrj7h64g6429l-python3.13-more-itertools-11.1.0/lib/python3.13/site-packages:/nix/store/l1gihiyv9dv98wkiy9zq0bmd7csjdla4-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/6y4sli6ava2l2sh5sfiy5mg45241dv1c-python3.13-pillow-13.0.0/lib/python3.13/site-packages:/nix/store/09cfkdlk1bj5h2qcmicl9hsfl75fbran-python3.13-prettytable-3.18.0/lib/python3.13/site-packages:/nix/store/qm9xvi54awnh499njz75h6wg66cg4lv9-python3.13-wcwidth-0.9.2/lib/python3.13/site-packages:/nix/store/yaxnkix07pfn6zjinvja733b9bxbkvrp-python3.13-psutil-7.2.2/lib/python3.13/site-packages:/nix/store/mhpmi7b60ncjnm51wy1fi1i9mp79nacf-python3.13-requests-2.34.2/lib/python3.13/site-packages:/nix/store/2amnj05j1zikzjajiqfxl5n1xjkg7cpf-python3.13-certifi-2026.10.23/lib/python3.13/site-packages:/nix/store/mp3rr34l9jdsda8k58f1bdw418ixpyy2-python3.13-charset-normalizer-3.5.1/lib/python3.13/site-packages:/nix/store/29ndgniny39f44ksc2vla1cwbd59wkbl-python3.13-idna-3.20/lib/python3.13/site-packages:/nix/store/cy7dwzpxrvpbs5bm937vs6cdk086mdfl-python3.13-urllib3-2.7.0/lib/python3.13/site-packages:/nix/store/zn1wclmb8p0g36vib6s20iil41sbnc2y-python3.13-rosbags-0.11.9/lib/python3.13/site-packages:/nix/store/4sfy5b1lh5qqs9pdmpcwkp6glnwm21y5-python3.13-apsw-3.51.0.0/lib/python3.13/site-packages:/nix/store/2nvbmm853rr9148mpw1bmfv6fn8d8i6a-python3.13-lz4-4.4.5/lib/python3.13/site-packages:/nix/store/d4qwc8b3i2rhxjpnlks5g70vrxv1c346-python3.13-ruamel-yaml-0.19.1/lib/python3.13/site-packages:/nix/store/jkvq83c623i9f0bsq38ldqcrswsxs81y-python3.13-ruamel-base-1.0.0/lib/python3.13/site-packages:/nix/store/4pnf142wn5zc926di6f42a0bxdywgq5f-python3.13-ruamel-yaml-clib-0.2.15/lib/python3.13/site-packages:/nix/store/br3qi9m340y6dwavsh8wjsa2jzv2h7xx-python3.13-zstandard-0.25.0/lib/python3.13/site-packages:/nix/store/qca3d6gc9iyrhpcc17ym2v0r37scq4nx-python3.13-backports-zstd-1.8.1/lib/python3.13/site-packages:/nix/store/3dsmsxl2z5drpi0p90rgfzcxkapcnkbb-python3.13-threadpoolctl-3.6.0/lib/python3.13/site-packages:/nix/store/lyhbkfj636dz38s087qyvibrigsp1w7r-python3.13-zeroconf-0.153.0/lib/python3.13/site-packages:/nix/store/nsac271rzahiavcdjlkqs7k8ksan3ddm-python3.13-ifaddr-0.2.0/lib/python3.13/site-packages&#x27;, &#x27;TERM&#x27;: &#x27;xterm-256color&#x27;, &#x27;NIX_NO_SELF_RPATH&#x27;: &#x27;1&#x27;, &#x27;PATH_LOCALE&#x27;: &#x27;/nix/store/79xavxy8j72254vjrwnd3lvnrb9gbjdr-locale-118/share/locale&#x27;, &#x27;SIZE&#x27;: &#x27;size&#x27;, &#x27;NIX_ATTRS_SH_FILE&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571/.attrs.sh&#x27;, &#x27;lt_cv_deplibs_check_method&#x27;: &#x27;pass_all&#x27;, &#x27;AR&#x27;: &#x27;ar&#x27;, &#x27;AS&#x27;: &#x27;as&#x27;, &#x27;TEMP&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571&#x27;, &#x27;SHLVL&#x27;: &#x27;1&#x27;, &#x27;NIX_BUILD_TOP&#x27;: &#x27;/nix/var/nix/builds/nix-95534-280368571&#x27;, &#x27;NM&#x27;: &#x27;nm&#x27;, &#x27;NIX_CFLAGS_COMPILE&#x27;: &#x27; -frandom-seed=g5b5vnckc9 -isystem /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include -fmacro-prefix-map=/nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-22.1.6+apple-sdk-27.0 -isystem /nix/store/4gzrk8d5gx9fijkzn7xpjf4qymmr9mid-compiler-rt-libc-21.1.8-dev/include -fmacro-prefix-map=/nix/store/4gzrk8d5gx9fijkzn7xpjf4qymmr9mid-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev -isystem /nix/store/2sbddd3x99964y12d0q2nlprfa95awgf-ceres-solver-2.2.0-dev/include -fmacro-prefix-map=/nix/store/2sbddd3x99964y12d0q2nlprfa95awgf-ceres-solver-2.2.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ceres-solver-2.2.0-dev -isystem /nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1/include -fmacro-prefix-map=/nix/store/q2z366qwb98xirxkbbzsk4llr8i2bjq7-eigen-3.4.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-eigen-3.4.1 -isystem /nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1/include -fmacro-prefix-map=/nix/store/5xzzkmi7qkf9kj7r1ydj4h094wrjay66-glog-0.7.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glog-0.7.1 -isystem /nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1/include -fmacro-prefix-map=/nix/store/ikd8hsfyqcvxhqmmnx6x68hab48jzj4k-gflags-2.3.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gflags-2.3.1 -isystem /nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev/include -fmacro-prefix-map=/nix/store/lxrg27nxdalqxqacd6pjakx5n75ydi9d-blas-3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-blas-3-dev -isystem /nix/store/w0ysf8ca1vrfjwnd8yjf53h01rj81khp-metis-5.2.1/include -fmacro-prefix-map=/nix/store/w0ysf8ca1vrfjwnd8yjf53h01rj81khp-metis-5.2.1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-metis-5.2.1 -isystem /nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev/include -fmacro-prefix-map=/nix/store/h0ah86dxmjp2llnnx527g8cj41mnwq4a-suitesparse-7.10.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-suitesparse-7.10.0-dev -isystem /nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev/include -fmacro-prefix-map=/nix/store/b4b2jm65k37j3n3fzi446b2425m9dhj8-curl-8.23.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-curl-8.23.0-dev -isystem /nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev/include -fmacro-prefix-map=/nix/store/0v8sxzkp5a51yayzhvmv3nlv1gg3sl17-brotli-1.2.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-brotli-1.2.1-dev -isystem /nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev/include -fmacro-prefix-map=/nix/store/jcyz8wfkcfc9c75v6pn7m7nfg9ipfsjw-krb5-1.22.3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-krb5-1.22.3-dev -isystem /nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev/include -fmacro-prefix-map=/nix/store/5xwcrd2rdyb64a4pdx9faxlx5l6ffsg9-nghttp2-1.70.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nghttp2-1.70.0-dev -isystem /nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev/include -fmacro-prefix-map=/nix/store/49nl6yzqr432cfs84ww98jvappdnfsj0-nghttp3-1.19.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nghttp3-1.19.0-dev -isystem /nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev/include -fmacro-prefix-map=/nix/store/yjyddb1vfi67p3447cq7105k54vkn31g-ngtcp2-1.26.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ngtcp2-1.26.0-dev -isystem /nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev/include -fmacro-prefix-map=/nix/store/75kmixv33dpzsy8afrg5igk6wxvw0b10-libidn2-2.3.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libidn2-2.3.8-dev -isystem /nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev/include -fmacro-prefix-map=/nix/store/dcykpgf1f81mb8cik0njh35pdgipv4s7-openssl-3.5.9-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.9-dev -isystem /nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev/include -fmacro-prefix-map=/nix/store/58cv4f4d497mqi0j69nwjfkkv09ir588-libpsl-0.23.3-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libpsl-0.23.3-dev -isystem /nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev/include -fmacro-prefix-map=/nix/store/w7wkzh0qrvld9f3zlwqbblmhlfgxvbvd-libssh2-1.11.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libssh2-1.11.1-dev -isystem /nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev/include -fmacro-prefix-map=/nix/store/4y0wa62l3v5mn1gsdzjk9fj5kffsnc0r-zlib-1.4-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.4-dev -isystem /nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev/include -fmacro-prefix-map=/nix/store/d8dfg7hq8lpigp6wx03xia36dfrhzf1r-zstd-1.6.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.6.0-dev -isystem /nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19/include -fmacro-prefix-map=/nix/store/nm0fshx1xv5m43kw0c26wrxvmsq4sw59-flatbuffers-25.12.19=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-flatbuffers-25.12.19 -isystem /nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev/include -fmacro-prefix-map=/nix/store/0zgdsr4s5ksq2iz60fgxjaia9c9s2531-glfw-3.4-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glfw-3.4-dev -isystem /nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7/include -fmacro-prefix-map=/nix/store/6y2v8mndpkaf9f8mvdqf33x338dvr17r-libpcap-1.10.7=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libpcap-1.10.7 -isystem /nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev/include -fmacro-prefix-map=/nix/store/xvfcphbxdn13dl2r3f4l8d0abw03791f-libpng-apng-1.6.59-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libpng-apng-1.6.59-dev -isystem /nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5/include -fmacro-prefix-map=/nix/store/j4c8v1sd2ksgzgsg6jh0r3pwfr305k8g-libtins-4.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libtins-4.5 -isystem /nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev/include -fmacro-prefix-map=/nix/store/j49xk0968c02r4c4gyfdh49278vacns1-libzip-1.11.4-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libzip-1.11.4-dev -isystem /nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev/include -fmacro-prefix-map=/nix/store/n3z1s4bk7xkkbs7p2h5rl4ypw95bmlrc-onetbb-2022.3.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-onetbb-2022.3.0-dev -isystem /nix/store/3lbw3f3wf5nyyn70mmrk2xf5z9drj5wq-python3-3.13.18/include -fmacro-prefi</pre>
