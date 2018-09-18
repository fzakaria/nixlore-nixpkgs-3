From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Tue, 18 Sep 2018 20:18:13 +0000
Message-ID: <43735.c422537545@nixpkgs.nixlore.dev>
In-Reply-To: <43735@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#issuecomment-422537545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43735&attempt_id=93f351c8-9d83-4362-b746-cf553fec27b9)

Attempted: idrisPackages.lightyear, idrisPackages.http

Partial log (click to expand)
```
Installing Http/Error.ibc to /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25/libs/http/Http
Installing 00http-idx.ibc to /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25/libs/http
Leaving directory `./src'
Attempting to install IdrisDocs for http in: /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25/doc/http
post-installation fixup
moving /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25/doc to /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25/share/doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25
/nix/store/da1nb6m81fvic0y9j4vbwkgp1m6gfgca-idris-lightyear-2017-09-10
/nix/store/r9l7mhzzphm2mg3pbj9qyrikpx5ark67-idris-http-2018-02-25
```
