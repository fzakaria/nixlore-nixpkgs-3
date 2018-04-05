From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Thu, 05 Apr 2018 09:52:26 +0000
Message-ID: <30473.c378881914@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-378881914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30473&attempt_id=5d61f63c-e0a7-4477-989f-47309736821d)

Attempted: pythonPackages.pybindgen, pythonPackages.pygccxml, castxml

Partial log (click to expand)
```
writing manifest file 'PyBindGen.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/wrnfb9766fhc0k2bayk2bmz3n92s4lns-python2.7-PyBindGen-0.18.0
/nix/store/hqqn0rjy5la9m9939zw8dgghxbna4jv6-python2.7-pygccxml-1.9.1
/nix/store/sik3875plq6pb8vd4gkja3w4j5ig1975-CastXML-20180403
```
