From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Sun, 27 May 2018 19:10:16 +0000
Message-ID: <41086.c392357685@nixpkgs.nixlore.dev>
In-Reply-To: <41086@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#issuecomment-392357685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41086&attempt_id=973987b9-99fa-43ee-a556-8d80c4a5f737)

Attempted: python2Packages.pyezminc

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.pyezminc

Partial log (click to expand)
```
In file included from /nix/store/qj5klm2wy0zdmc77ah7yq06l6n684qrb-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/ndarraytypes.h:1816:0,
                 from /nix/store/qj5klm2wy0zdmc77ah7yq06l6n684qrb-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/ndarrayobject.h:18,
                 from /nix/store/qj5klm2wy0zdmc77ah7yq06l6n684qrb-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/arrayobject.h:4,
                 from extension_type_memoryview.cpp:580:
/nix/store/qj5klm2wy0zdmc77ah7yq06l6n684qrb-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
building of '/nix/store/q7ifrgp5rc01chib7bri9y5hmn3kndzk-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qa6h90rlyizszlpbcrsdkqak4acm0nvh-python2.7-pyezminc-1.2.01.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qa6h90rlyizszlpbcrsdkqak4acm0nvh-python2.7-pyezminc-1.2.01.drv' failed
```
