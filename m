From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jsonrpclib-pelix: Remove moredread as maintainer
Date: Thu, 07 Nov 2019 17:36:14 +0000
Message-ID: <72852.c551184813@nixpkgs.nixlore.dev>
In-Reply-To: <72852@nixpkgs.nixlore.dev>
References: <72852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72852#issuecomment-551184813
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-cash also mentions it,
```
$ rg jsonrpclib-pelix
pkgs/top-level/python-packages.nix
2577:  jsonrpclib-pelix = callPackage ../development/python-modules/jsonrpclib-pelix {};

pkgs/applications/misc/electron-cash/default.nix
17:    jsonrpclib-pelix

pkgs/applications/misc/electrum/ltc.nix
27:    jsonrpclib-pelix

pkgs/applications/misc/electrum/default.nix
65:    jsonrpclib-pelix

pkgs/development/python-modules/jsonrpclib-pelix/default.nix
7:  pname = "jsonrpclib-pelix";
19:    homepage = https://pypi.python.org/pypi/jsonrpclib-pelix/;
```
