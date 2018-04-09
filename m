From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Mon, 09 Apr 2018 21:57:10 +0000
Message-ID: <38300.c379906576@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-379906576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=908298da-83e9-40c8-854a-74c8b7c220c1)

Attempted: bepasty

Partial log (click to expand)
```
test [compile-fail] compile-fail-fulldeps/gated-quote.rs ... ok
test [compile-fail] compile-fail-fulldeps/gated-macro-reexports.rs ... ok
test [compile-fail] compile-fail-fulldeps/issue-18986.rs ... ok
test [compile-fail] compile-fail-fulldeps/explore-issue-38412.rs ... ok
building of '/nix/store/36rq4v2m89p1r1i8vv4lh9ay89pangil-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/hrbjq2kvdyzpf96q608wiqfcf0hw7vdc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qr7kxbwwad58zh5dhfv9mkzqp0qjffas-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xrcl7p58v9h34xi3ccs501yw4a6cvzc9-python2.7-selenium-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f12qb0qgba5iaqr98sb4sm11yz72578x-python2.7-bepasty-0.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f12qb0qgba5iaqr98sb4sm11yz72578x-python2.7-bepasty-0.4.0.drv' failed
```
