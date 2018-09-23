From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjet: init at 1.3.0
Date: Sun, 23 Sep 2018 20:39:45 +0000
Message-ID: <47243.c423846188@nixpkgs.nixlore.dev>
In-Reply-To: <47243@nixpkgs.nixlore.dev>
References: <47243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47243#issuecomment-423846188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47243&attempt_id=7bf3af3a-693c-4bb6-aa97-34aa92f66db2)

Attempted: python27Packages.pyjet, python36Packages.pyjet

Partial log (click to expand)
```
writing manifest file 'pyjet.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/pyjet/_libpyjet.cpython-36m-aarch64-linux-gnu.so -> pyjet

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/hd3lw6c9vs158kxdm54friqgmhc3nj2c-python2.7-pyjet-1.3.0
/nix/store/w9sgz2i6h5ky7if2r632dgaaa6jj7a9v-python3.6-pyjet-1.3.0
```
