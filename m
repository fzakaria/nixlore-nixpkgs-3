From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmol init, pymol -> 2.1.0 and tidied up all-packages.nix
Date: Thu, 26 Apr 2018 18:45:40 +0000
Message-ID: <37855.c384750102@nixpkgs.nixlore.dev>
In-Reply-To: <37855@nixpkgs.nixlore.dev>
References: <37855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37855#issuecomment-384750102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37855&attempt_id=e608ad85-b1fb-450a-8a41-5fc1018b261a)

Attempted: jmol, pymol

Partial log (click to expand)
```
reading manifest file 'pymol.egg-info/SOURCES.txt'
writing manifest file 'pymol.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.6/pymol/_cmd.cpython-36m-x86_64-linux-gnu.so -> modules/pymol
copying build/lib.linux-x86_64-3.6/chempy/champ/_champ.cpython-36m-x86_64-linux-gnu.so -> modules/chempy/champ

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
