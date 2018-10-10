From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.atom: init at 0.4.1
Date: Wed, 10 Oct 2018 01:04:39 +0000
Message-ID: <48133.c428403018@nixpkgs.nixlore.dev>
In-Reply-To: <48133@nixpkgs.nixlore.dev>
References: <48133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48133#issuecomment-428403018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48133&attempt_id=36747aaf-6a43-4824-8e9a-451e0be2a932)

Attempted: python2Packages.atom, python3Packages.atom

Partial log (click to expand)
```
running build_ext
copying build/lib.linux-x86_64-3.6/atom/catom.cpython-36m-x86_64-linux-gnu.so -> atom
copying build/lib.linux-x86_64-3.6/atom/datastructures/sortedmap.cpython-36m-x86_64-linux-gnu.so -> atom/datastructures

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/qrjxa6agic1xlv4smp06drh0rg1f5z7y-python2.7-atom-0.4.1
/nix/store/gg27h2m4l0p7pc9ph47ww102grqchhhk-python3.6-atom-0.4.1
```
