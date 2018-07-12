From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: 2.3.0 -> 2.4.0
Date: Thu, 12 Jul 2018 07:11:53 +0000
Message-ID: <43389.c404412609@nixpkgs.nixlore.dev>
In-Reply-To: <43389@nixpkgs.nixlore.dev>
References: <43389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43389#issuecomment-404412609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43389&attempt_id=098ed623-17a3-4a19-8bd1-fc99eebcd7b0)

Attempted: python27Packages.geojson, python36Packages.geojson

Partial log (click to expand)
```
Processing ./geojson-2.4.0-py2.py3-none-any.whl
Installing collected packages: geojson
Successfully installed geojson-2.4.0
/private/tmp/nix-build-python3.6-geojson-2.4.0.drv-0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vx41344wl3f2c8zwznfdy07knyfyx18-python3.6-geojson-2.4.0/lib
patching script interpreter paths in /nix/store/9vx41344wl3f2c8zwznfdy07knyfyx18-python3.6-geojson-2.4.0
/nix/store/51kf87gikychpg9cgjf5p65wd2h5nvjc-python2.7-geojson-2.4.0
/nix/store/9vx41344wl3f2c8zwznfdy07knyfyx18-python3.6-geojson-2.4.0
```
