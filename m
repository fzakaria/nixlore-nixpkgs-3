From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjet: init at 1.3.0
Date: Sun, 23 Sep 2018 20:34:47 +0000
Message-ID: <47243.c423845894@nixpkgs.nixlore.dev>
In-Reply-To: <47243@nixpkgs.nixlore.dev>
References: <47243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47243#issuecomment-423845894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47243&attempt_id=358dde33-989a-4a4b-a72c-f2f441607866)

Attempted: python27Packages.pyjet, python36Packages.pyjet

Partial log (click to expand)
```
writing manifest file 'pyjet.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.6-x86_64-3.6/pyjet/_libpyjet.cpython-36m-darwin.so -> pyjet

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/nip7zch4n4y6d5agfg9xh8vifvaqd99x-python2.7-pyjet-1.3.0
/nix/store/1bfmryd0b3m53h6bsqb1bx61laz9b8vh-python3.6-pyjet-1.3.0
```
