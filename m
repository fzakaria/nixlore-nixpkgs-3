From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Tue, 18 Sep 2018 21:30:09 +0000
Message-ID: <43735.c422562643@nixpkgs.nixlore.dev>
In-Reply-To: <43735@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#issuecomment-422562643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43735&attempt_id=a91af7dc-cf06-4861-a7a9-99ae3babaf52)

Attempted: idrisPackages.lightyear, idrisPackages.http

Partial log (click to expand)
```
Leaving directory `./src'
Attempting to install IdrisDocs for http in: /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25/doc/http
post-installation fixup
moving /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25/doc to /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25
checking for references to /build in /nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25...
/nix/store/5ni2lij6iwvl2fj37f4srvdig1gcir5d-idris-lightyear-2017-09-10
/nix/store/j1n2qp6lanxwjvrxch4zlfwjm52dnpxn-idris-http-2018-02-25
```
