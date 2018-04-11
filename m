From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Wed, 11 Apr 2018 14:13:09 +0000
Message-ID: <38300.c380466924@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-380466924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=69512f7d-558e-403d-9fec-75056f2f1183)

Attempted: bepasty

Partial log (click to expand)
```
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/libstd/sys_common/thread_info.rs.rej
builder for ‘/nix/store/y2qfvhnrq8ypnha05qsdg9xdghw9xhgr-rustc-1.25.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/g6dbhzp33465pwl5403m86qyiwkrcksd-cargo-0.26.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qvv4nakvn7zsj1faz33807c1dfj14rb5-geckodriver-unstable-2018-02-24.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/c2wjnaq3sszkk5ssqny54f4yxikcx0r8-python2.7-selenium-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jh1gc9xbkhy0p315zbzyswahnr79kh1j-python2.7-bepasty-0.4.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jh1gc9xbkhy0p315zbzyswahnr79kh1j-python2.7-bepasty-0.4.0.drv’ failed
```
