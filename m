From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.3.0 -> 1.4.0
Date: Sat, 24 Nov 2018 00:38:42 +0000
Message-ID: <50970.c441333213@nixpkgs.nixlore.dev>
In-Reply-To: <50970@nixpkgs.nixlore.dev>
References: <50970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50970#issuecomment-441333213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50970&attempt_id=db533123-25eb-4c37-8a41-2ba971c4520a)

Attempted: hyperfine

Partial log (click to expand)
```
test hyperfine::units::test_unit_short_name ... ok

test result: ok. 11 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q549dscp7a4sa6phn4xz6873yrv9cywg-hyperfine-1.4.0/bin
patching script interpreter paths in /nix/store/q549dscp7a4sa6phn4xz6873yrv9cywg-hyperfine-1.4.0
/nix/store/q549dscp7a4sa6phn4xz6873yrv9cywg-hyperfine-1.4.0
```
