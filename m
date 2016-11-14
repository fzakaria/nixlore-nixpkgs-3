From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Mon, 14 Nov 2016 21:02:12 +0000
Message-ID: <20386.c260461475@nixpkgs.nixlore.dev>
In-Reply-To: <20386@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#issuecomment-260461475
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default it runs [`pythons setup.py test`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/build-python-package.nix#L71).

Sometimes, another test runner is needed. See `python-packages.nix` for examples where the `checkPhase` is passed to `buildPythonPackage`.
