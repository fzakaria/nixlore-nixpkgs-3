From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmol init, pymol -> 2.1.0 and tidied up all-packages.nix
Date: Wed, 25 Apr 2018 21:14:00 +0000
Message-ID: <37855.c384436176@nixpkgs.nixlore.dev>
In-Reply-To: <37855@nixpkgs.nixlore.dev>
References: <37855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37855#issuecomment-384436176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37855&attempt_id=3389419f-0b51-45a2-8726-ad9bd7b820b4)

Attempted: pymol

The following builds were skipped because they don't evaluate on aarch64-linux: jmol

Partial log (click to expand)
```
writing manifest file 'pymol.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/pymol/_cmd.cpython-36m-aarch64-linux-gnu.so -> modules/pymol
copying build/lib.linux-aarch64-3.6/chempy/champ/_champ.cpython-36m-aarch64-linux-gnu.so -> modules/chempy/champ

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/a3zsgv9h3qj6mj4pxpa90dcszyjkqr3v-pymol-2.1.0
```
