From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Wed, 11 Apr 2018 13:57:30 +0000
Message-ID: <38300.c380461333@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-380461333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=bf065b23-147f-48f9-94de-ec970653b55d)

Attempted: bepasty

Partial log (click to expand)
```
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/libstd/sys_common/thread_info.rs.rej
builder for '/nix/store/7ns5z1p4gnzv6s2x056b8a6bh33g42ns-rustc-1.25.0.drv' failed with exit code 1
cannot build derivation '/nix/store/vsx7yh0j55abc3hf0fr0n328447kgq70-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vrb1n4b3nyl4z7gk5mq8hcg1vnmbzymw-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4lb1gypmnk9cmb0mx8fq2jxwsvkyc293-python2.7-selenium-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9s7xfli54fwm6rmbkh91wlj4vi22kh9h-python2.7-bepasty-0.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9s7xfli54fwm6rmbkh91wlj4vi22kh9h-python2.7-bepasty-0.4.0.drv' failed
```
