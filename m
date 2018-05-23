From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Wed, 23 May 2018 04:03:18 +0000
Message-ID: <40955.c391213332@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391213332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=6da0de0e-d72f-44af-a364-a7e6b4297848)

Attempted: redshift

Partial log (click to expand)
```
test [rustdoc] rustdoc/issue-22025.rs ... ok
test [rustdoc] rustdoc/issue-27862.rs ... ok
test [rustdoc] rustdoc/issue-28478.rs ... ok
building of '/nix/store/jckvcf9b6523zhlps3adar5b7jb7gghq-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/qa3gl51xq13wj0r8vk9wjrcxg61as2am-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fqzc8px70xw3m6a33x6ay6r7d324lvf1-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lr1691944p5f5qins2vq03c6nzrnsz75-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bsh3smym4a5a9qp5p6wqb0205sq4lj17-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dadx3cp50y1nh7gz9930g1xn211ysfc2-redshift-1.12.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dadx3cp50y1nh7gz9930g1xn211ysfc2-redshift-1.12.drv' failed
```
