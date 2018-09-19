From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 2018-02-05 -> 1.3.6
Date: Wed, 19 Sep 2018 00:08:49 +0000
Message-ID: <46869.c422600696@nixpkgs.nixlore.dev>
In-Reply-To: <46869@nixpkgs.nixlore.dev>
References: <46869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46869#issuecomment-422600696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46869&attempt_id=21db4601-3b36-4dad-8578-ae91130da8b5)

Attempted: python27Packages.murmurhash, python36Packages.murmurhash, cmake

Partial log (click to expand)
```
cannot build derivation '/nix/store/0n510fjhsyxijycgdf4dzbb879ryrhpr-python2.7-Cython-0.28.3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/zcgdb22vffccgsg9r0hvlr72wj07ly60-python3.6-bootstrapped-pip-18.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zpigwqw7fal4yjspxws152wwxmlj48sj-python2.7-murmurhash-0.28.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/paf6qsmcw1jys804nzs9qiy2ax2sbsvr-python3.6-setuptools-40.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/r00528if901pg14qbphgga4gkqzkf55s-python3.6-coverage-4.5.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hqcm14b0qff8v0mi4kc0kdwbdrzs05yk-python3.6-nose-1.3.7.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/j0cj0h11v2njisas3vz4fklanapk6g5x-python3.6-pkgconfig-1.4.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9vylz5qq7pgawv3mgj59wnlvvwqk0a2s-python3.6-Cython-0.28.3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/62z80c8d7r4hxkdy515yyncsij2va608-python3.6-murmurhash-0.28.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/62z80c8d7r4hxkdy515yyncsij2va608-python3.6-murmurhash-0.28.0.drv', '/nix/store/bmlhcg5vj6k40psxjk5wkl1jcwi298n3-cmake-3.12.1.drv', '/nix/store/zpigwqw7fal4yjspxws152wwxmlj48sj-python2.7-murmurhash-0.28.0.drv' failed
```
