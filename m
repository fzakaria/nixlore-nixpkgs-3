From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest: do not store .pytest_cache in $out
Date: Thu, 10 May 2018 07:58:23 +0000
Message-ID: <40273.c387981730@nixpkgs.nixlore.dev>
In-Reply-To: <40273@nixpkgs.nixlore.dev>
References: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-387981730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occurrences:
```
$ git grep 'py.test $out'
pkgs/development/python-modules/autobahn/default.nix:    py.test $out
pkgs/development/python-modules/cairocffi/default.nix:    py.test $out/${python.sitePackages}
pkgs/development/python-modules/hyperlink/default.nix:    py.test $out
pkgs/development/python-modules/pandas/default.nix:    py.test $out/${python.sitePackages}/pandas --skip-slow --skip-network \
pkgs/development/python-modules/pyzmq/default.nix:    py.test $out/${python.sitePackages}/zmq/ -k "not test_socket \
pkgs/development/python-modules/spake2/default.nix:    py.test $out
pkgs/development/python-modules/xarray/default.nix:    py.test $out/${python.sitePackages}
pkgs/top-level/python-packages.nix:      py.test $out/${python.sitePackages}
pkgs/top-level/python-packages.nix:      py.test $out
pkgs/top-level/python-packages.nix:      py.test $out
pkgs/top-level/python-packages.nix:      py.test $out/${python.sitePackages}
```
