From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.8.2 -> 0.9
Date: Wed, 23 May 2018 07:17:10 +0000
Message-ID: <40965.c391245442@nixpkgs.nixlore.dev>
In-Reply-To: <40965@nixpkgs.nixlore.dev>
References: <40965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40965#issuecomment-391245442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40965&attempt_id=fc7e96e8-5e76-46b5-a297-64a70263881f)

Attempted: jgmenu

Partial log (click to expand)
```
test [compile-fail] compile-fail/variance-invariant-arg-trait-match.rs ... ok
test [compile-fail] compile-fail/variance-invariant-self-trait-match.rs ... ok
test [compile-fail] compile-fail/variance-issue-20533.rs ... ok
test [compile-fail] compile-fail/variance-object-types.rs ... ok
test [compile-fail] compile-fail/variance-regions-direct.rs ... ok
building of '/nix/store/jckvcf9b6523zhlps3adar5b7jb7gghq-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/qa3gl51xq13wj0r8vk9wjrcxg61as2am-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fqzc8px70xw3m6a33x6ay6r7d324lvf1-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jh78ybs3k7ngm9qcrjpzxw54fwji483n-jgmenu-0.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jh78ybs3k7ngm9qcrjpzxw54fwji483n-jgmenu-0.9.drv' failed
```
