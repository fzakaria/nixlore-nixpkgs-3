From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 21:00:27 +0000
Message-ID: <38528.c379376991@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379376991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=59085899-9dc9-4eb2-a4e8-f0c5d2464e97)

Attempted: libedit

Partial log (click to expand)
```
cannot build derivation '/nix/store/2yrjzpv32hn4y136yy38zxlk03ygr456-libiconv-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bxsx5c9pw038y3rn9g2yd2x2dn2j3av0-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nc45nhdvlxjs3hl99zn15qcxcwqhj4jd-openssl-1.0.2o.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mvjl457f3zl2p9fcpsb006v5falr6pxx-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vifydnhay6fszdyqjqz6k5f3cgsp60zl-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ny5bs8qc65m9pfikjw7p5yj6yz39r537-nghttp2-1.24.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yx7lli9kzwdmfd9yjk2x1cydmzfhl11x-curl-7.58.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ffab8yaf1rary7qzpm4mvcq74x7g7qra-libedit-20170329-3.1.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lj5imwc0izrdzzg8lds75mbdfk4kasy2-libedit-20170329-3.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lj5imwc0izrdzzg8lds75mbdfk4kasy2-libedit-20170329-3.1.drv' failed
```
