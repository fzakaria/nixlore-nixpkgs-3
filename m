From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.awesome-slugify: fix build
Date: Fri, 09 Feb 2018 15:45:28 +0000
Message-ID: <34764.c364470695@nixpkgs.nixlore.dev>
In-Reply-To: <34764@nixpkgs.nixlore.dev>
References: <34764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34764#issuecomment-364470695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34764&attempt_id=b06c3aff-a026-42a2-ab23-587876832d81)

Partial log (click to expand)
```
/tmp/nix-build-OctoPrint-1.3.5.drv-0/source/src/octoprint/server/__init__.py:14: ExtDeprecationWarning: Importing flask.ext.assets is deprecated, use flask_assets instead.
  from flask.ext.assets import Environment, Bundle
........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 552 tests in 26.250s

OK
/nix/store/1pwry2vwqps6bchpv591i6bs2mwk09v2-python2.7-awesome-slugify-1.6.5
/nix/store/d98zkj4zlz1ncyq9iwqplkzxhpbhd3jl-python3.6-awesome-slugify-1.6.5
/nix/store/26p8i2n14cy660f6aw22zyr8d9icqc0x-OctoPrint-1.3.5
```
