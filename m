From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racerd: 2017-02-17 -> 2017-09-15
Date: Tue, 20 Feb 2018 19:19:50 +0000
Message-ID: <35228.c367088334@nixpkgs.nixlore.dev>
In-Reply-To: <35228@nixpkgs.nixlore.dev>
References: <35228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35228#issuecomment-367088334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35228&attempt_id=090fb018-8c65-4254-a760-904feceee7fe)

Partial log (click to expand)
```
cannot build derivation '/nix/store/1srab01w45mf8sq84v490z7g2x393240-rust_crates-io-0.11.0.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/ysgr8mc5x5jn23zlx8526zrywdhymqms-rust_docopt-0.8.1.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/k45a8czj6hhkp3gdfzf9msn6wczy9z36-rust_git2-curl-0.7.0.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/f94xyc6glqgzmy3pq9rjrcg2j6arjimd-rust_ignore-0.2.2.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/31a3lv5912r9z23snbq8zry9cqn0jji4-rust_cargo-0.22.0.drv': 78 dependencies couldn't be built
cannot build derivation '/nix/store/l336s50mcqp3qabawxwdy4rsk5p6hmhc-rust_cargo-vendor-0.1.13.drv': 79 dependencies couldn't be built
cannot build derivation '/nix/store/l9701zk9xllljh1s0xkms45n63hvv20b-racerd-2017-09-15-vendor.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fkqfl2hpk9x5n19fjllm5bb5vvk77x6g-racerd-2017-09-15.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m4gjz77y8d9h0myhpfs67dhgc43x9bac-ycmd-2017-11-05.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fkqfl2hpk9x5n19fjllm5bb5vvk77x6g-racerd-2017-09-15.drv', '/nix/store/m4gjz77y8d9h0myhpfs67dhgc43x9bac-ycmd-2017-11-05.drv' failed
```
