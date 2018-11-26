From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.manuel: 1.8.0 -> 1.10.1
Date: Mon, 26 Nov 2018 03:39:57 +0000
Message-ID: <51029.c441510178@nixpkgs.nixlore.dev>
In-Reply-To: <51029@nixpkgs.nixlore.dev>
References: <51029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51029#issuecomment-441510178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51029&attempt_id=c557cb80-0d40-4400-9db8-3b77079fef68)

Attempted: pythonPackages.manuel, python3Packages.manuel

Partial log (click to expand)
```
cannot build derivation '/nix/store/yz7adx42y0x935cwy3khhk3yd23g802y-python2.7-manuel-1.10.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/78sbhnfksgr73xqxlbfqsx0fd6bkmplr-python3.7-six-1.11.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1hxazfkbpcj1dbgk3hdidjl5h5bqhl74-python3.7-zope.event-4.0.3.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w8pqcfp0rmwjzhb54grrbiy5g1192anz-python3.7-zope.interface-4.5.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/90dc648878ldw631qp7nxnb7axgryn09-python3.7-zope.exceptions-4.0.8.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9hc6snha5f0w69b145426wj0avbfwm8p-python3.7-zope.proxy-4.1.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/75ldgfj7yqm0zvy4llcn2mc035m53syg-python3.7-zope.location-4.0.3.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zcr20772x60f92ha598qhz5l3yyk5bj2-python3.7-zope.testing-4.6.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/6q0vm3nw5qlxg070lpr2h16qf919ahlj-python3.7-manuel-1.10.1.drv': 8 dependencies couldn't be built
error: build of '/nix/store/6q0vm3nw5qlxg070lpr2h16qf919ahlj-python3.7-manuel-1.10.1.drv', '/nix/store/yz7adx42y0x935cwy3khhk3yd23g802y-python2.7-manuel-1.10.1.drv' failed
```
