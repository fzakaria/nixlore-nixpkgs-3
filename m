From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 17:37:52 +0000
Message-ID: <46655.c421431596@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421431596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=4d5633b5-0616-4223-a1dd-850f25a349af)

Attempted: codimd

Partial log (click to expand)
```
[ 69%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/JSSourceBufferList.cpp.o
building of '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2pg7fy6xnklvpjkg28b3d3c41cdqj8x9-phantomjs-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pvcrjh7kdc3kzaqb8ikvyn1w1xhi0dvc-node-js-url-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/21d5dpd5477imp7s9jqcv98gj9q7w2mn-node-markdown-pdf-8.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k7d8sc8znscdjs67whyxqfvk2ymlb1ra-node-phantomjs-prebuilt-2.1.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c2myb3s41d5hgnhm3idiivl67n2v3wq5-codemirror-hackmdio-05-07-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p3hyh0gmn1sfmfsl66076d7wmzm84vrz-codimd-env.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g18i1zc9wvw0r068r57rqp8s6afjx0az-codimd-1.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/g18i1zc9wvw0r068r57rqp8s6afjx0az-codimd-1.2.0.drv' failed
```
