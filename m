From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Wed, 24 Oct 2018 22:23:22 +0000
Message-ID: <49055.c432849013@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-432849013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=21126318-24d6-422d-95db-c9742fa5f39d)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
OK
-- Finished cmake --build for pyarrow
Bundling includes: release/include
Moving built C-extension release/lib.cpython-36m-x86_64-linux-gnu.so to build path /build/apache-arrow-0.9.0/python/pyarrow/lib.cpython-36m-x86_64-linux-gnu.so
Moving built C-extension release/_parquet.cpython-36m-x86_64-linux-gnu.so to build path /build/apache-arrow-0.9.0/python/pyarrow/_parquet.cpython-36m-x86_64-linux-gnu.so
release/_orc.cpython-36m-x86_64-linux-gnu.so
Cython module _orc failure permitted
release/plasma.cpython-36m-x86_64-linux-gnu.so
Cython module plasma failure permitted
/nix/store/gpqp71jpvgydv2gymrs1968app6qabgf-python3.6-pyarrow-0.9.0
```
