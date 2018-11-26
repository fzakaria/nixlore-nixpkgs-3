From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yattag: init at 1.10.1
Date: Mon, 26 Nov 2018 01:57:47 +0000
Message-ID: <51056.c441496853@nixpkgs.nixlore.dev>
In-Reply-To: <51056@nixpkgs.nixlore.dev>
References: <51056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51056#issuecomment-441496853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51056&attempt_id=5392fe4b-e292-4e27-84a6-e8de8513ef1b)

Attempted: pythonPackages.yattag, python3Packages.yattag

Partial log (click to expand)
```
cannot build derivation '/nix/store/2l0x0jp2qspmlbjlcp85n3bp7n7v93cq-python2.7-setuptools-40.4.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pmvp1fpkkrcgcqwq4hpqayjrv4kqlqvm-ninja-1.8.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/13wjf36kwwhsz6ig52mpgqxynvsdzz07-python2.7-yattag-1.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/14g4mv488iib7w86ikhvvxd7b3pn13b5-swift-corefoundation.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w0h8gaaxvpknn7wgiqs4axadv8s8p1m9-python3-3.7.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7nllncab6l92xzg41gqg7cgkl9m5vvlz-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mk3gifl82v1msww1wbsifn1k9cg40x2r-python3.7-bootstrapped-pip-18.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/48w4pqp5xlm9xg5r1vzin8arhgm8b735-python3.7-setuptools-40.4.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/s35m758ygfxpci7nwspmkdfj0jznca94-python3.7-yattag-1.10.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/13wjf36kwwhsz6ig52mpgqxynvsdzz07-python2.7-yattag-1.10.1.drv', '/nix/store/s35m758ygfxpci7nwspmkdfj0jznca94-python3.7-yattag-1.10.1.drv' failed
```
