From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Thu, 05 Apr 2018 10:04:50 +0000
Message-ID: <30473.c378885026@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-378885026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30473&attempt_id=03074dbf-8bed-4ad7-8503-473d9b98cac0)

Attempted: python3Packages.pybindgen, python3Packages.pygccxml, castxml

Partial log (click to expand)
```
writing manifest file 'PyBindGen.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/vsqdazl4s4za7ijixmdfw3r0yv51sfvk-python3.6-PyBindGen-0.18.0
/nix/store/nf4zxdvs615i0gvj9r9br6gchgvxd02p-python3.6-pygccxml-1.9.1
/nix/store/67sl6kydgifzjv37sh7kzzwv5g71cli7-CastXML-20180403
```
