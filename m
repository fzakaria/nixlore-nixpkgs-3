From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.docutils: fix on darwin
Date: Tue, 27 Nov 2018 20:27:41 +0000
Message-ID: <51135.c442205161@nixpkgs.nixlore.dev>
In-Reply-To: <51135@nixpkgs.nixlore.dev>
References: <51135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51135#issuecomment-442205161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51135&attempt_id=a7c974ca-4e9c-4c6b-849d-eb5dddf0a1a6)

Attempted: python37Packages.docutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/vr2674gsqv0j5fjwaiiw24fjmhfy4wgh-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1y2n9z1cag2wb25kb4nj68ayzqs5p5q4-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pmvp1fpkkrcgcqwq4hpqayjrv4kqlqvm-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/14g4mv488iib7w86ikhvvxd7b3pn13b5-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w0h8gaaxvpknn7wgiqs4axadv8s8p1m9-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7nllncab6l92xzg41gqg7cgkl9m5vvlz-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mk3gifl82v1msww1wbsifn1k9cg40x2r-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/48w4pqp5xlm9xg5r1vzin8arhgm8b735-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a9i9f9wjhph55qxd4j9cvy6dwwsqpyzc-python3.7-docutils-0.14.drv': 6 dependencies couldn't be built
error: build of '/nix/store/a9i9f9wjhph55qxd4j9cvy6dwwsqpyzc-python3.7-docutils-0.14.drv' failed
```
