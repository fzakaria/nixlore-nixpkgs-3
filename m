From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: 2.0.12 -> 2.0.14
Date: Sun, 22 Jul 2018 06:27:48 +0000
Message-ID: <43947.c406844437@nixpkgs.nixlore.dev>
In-Reply-To: <43947@nixpkgs.nixlore.dev>
References: <43947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43947#issuecomment-406844437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43947&attempt_id=eebdb10c-1638-4215-a1d2-f14b70142b13)

Attempted: rustracer

Partial log (click to expand)
```
test src/racer/util.rs - util::get_rust_src_path (line 355) ... ok

test result: ok. 8 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pymn6n2knafkhjjvdn1phk15zdypr4ah-racer-2.0.14/bin
patching script interpreter paths in /nix/store/pymn6n2knafkhjjvdn1phk15zdypr4ah-racer-2.0.14
/nix/store/pymn6n2knafkhjjvdn1phk15zdypr4ah-racer-2.0.14
```
