From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.awesome-slugify: fix build
Date: Fri, 09 Feb 2018 15:46:32 +0000
Message-ID: <34764.c364471022@nixpkgs.nixlore.dev>
In-Reply-To: <34764@nixpkgs.nixlore.dev>
References: <34764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34764#issuecomment-364471022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34764&attempt_id=17881130-131c-458a-a495-74fabbfd686c)

Partial log (click to expand)
```
/build/source/src/octoprint/server/__init__.py:14: ExtDeprecationWarning: Importing flask.ext.assets is deprecated, use flask_assets instead.
  from flask.ext.assets import Environment, Bundle
........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 552 tests in 49.889s

OK
/nix/store/39zj4i568mshhb8wgcl2wm5f5k63bs2z-python2.7-awesome-slugify-1.6.5
/nix/store/f317yhx4apmc4z3z46nqryngbcx6kjva-python3.6-awesome-slugify-1.6.5
/nix/store/0hc7gmrrmj2f9y4kycxb9jizs783m3ky-OctoPrint-1.3.5
```
