From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.atom: init at 0.4.1
Date: Wed, 10 Oct 2018 01:04:45 +0000
Message-ID: <48133.c428403030@nixpkgs.nixlore.dev>
In-Reply-To: <48133@nixpkgs.nixlore.dev>
References: <48133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48133#issuecomment-428403030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48133&attempt_id=5892b401-5b96-4a2d-93ef-aef3071b9e5e)

Attempted: python2Packages.atom, python3Packages.atom

Partial log (click to expand)
```
running build_ext
copying build/lib.linux-aarch64-3.6/atom/catom.cpython-36m-aarch64-linux-gnu.so -> atom
copying build/lib.linux-aarch64-3.6/atom/datastructures/sortedmap.cpython-36m-aarch64-linux-gnu.so -> atom/datastructures

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/xdcm8jw6bapx1l04rmczffngzjqjn9jh-python2.7-atom-0.4.1
/nix/store/l4sv36lf421i7myfckax1rdh0kzh62nh-python3.6-atom-0.4.1
```
