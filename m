From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:27:57 +0000
Message-ID: <46488.c420049190@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420049190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=36f56cf0-4141-4f9a-b6fe-353de8cb0019)

Attempted: python27Packages.pydub, python36Packages.pydub

Partial log (click to expand)
```
Ran 88 tests in 109.835s

FAILED (failures=1)
builder for '/nix/store/45zjdddhp4v3a1y3aw03xys6j7za5acj-python2.7-pydub-0.22.1.drv' failed with exit code 1
...............................................................................................
----------------------------------------------------------------------
Ran 95 tests in 125.035s

OK
error: build of '/nix/store/45zjdddhp4v3a1y3aw03xys6j7za5acj-python2.7-pydub-0.22.1.drv' failed
```
