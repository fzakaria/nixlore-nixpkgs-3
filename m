From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Thu, 05 Apr 2018 09:51:15 +0000
Message-ID: <30473.c378881582@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-378881582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30473&attempt_id=fee133bc-1601-4a6e-b519-ed7a3fe9fde0)

Attempted: pythonPackages.pybindgen, pythonPackages.pygccxml, castxml

Partial log (click to expand)
```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s


OK
/nix/store/p1v8y9g1yrbab2m22h48m05wf42rhyf0-python2.7-PyBindGen-0.18.0
/nix/store/9gsqlkirlp26462bckajjy03xg4fzx06-python2.7-pygccxml-1.9.1
/nix/store/67sl6kydgifzjv37sh7kzzwv5g71cli7-CastXML-20180403
```
