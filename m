From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otter-browser: 0.9.94 -> 0.9.96
Date: Sat, 17 Mar 2018 09:37:42 +0000
Message-ID: <37239.c373907284@nixpkgs.nixlore.dev>
In-Reply-To: <37239@nixpkgs.nixlore.dev>
References: <37239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37239#issuecomment-373907284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37239&attempt_id=29718b23-9b44-4b89-a7a5-8684cc55a77c)

Attempted: otter-browser

Partial log (click to expand)
```
running tests
check flags: -j4 -l4 SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash VERBOSE=y check
make: Nothing to be done for 'check'.
installing
install flags: install SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
/nix/store/w3k60lgxbkj1sj1zpyh50671qpky0v1w-stdenv-darwin/setup: line 106: /nix/store/59mrflnbkj0lksyddh03zgjs0qisdrbr-qtwebengine-5.10.1/libexec/qt.conf: No such file or directory
builder for '/nix/store/5i18cdf0bf49llhfs6wwg1k8w9r7cgh6-qtwebengine-5.10.1.drv' failed with exit code 1
cannot build derivation '/nix/store/lazd0hag0ippfb04pmpc922gc2s9v474-otter-browser-0.9.96.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lazd0hag0ippfb04pmpc922gc2s9v474-otter-browser-0.9.96.drv' failed
```
