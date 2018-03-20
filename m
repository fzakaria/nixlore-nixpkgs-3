From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Tue, 20 Mar 2018 22:40:13 +0000
Message-ID: <37196.c374781699@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374781699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=9f6cf75a-9a5b-4e83-ad9f-d0b2dfc261a1)

Attempted: arrow-cpp, gflags, parquet-cpp, rapidjson

Partial log (click to expand)
```
-- Installing: /nix/store/4603ha0m1c8znyqxbslma1vga47n0w3g-parquet-cpp-1.4.0/include/parquet/util/stopwatch.h
-- Installing: /nix/store/4603ha0m1c8znyqxbslma1vga47n0w3g-parquet-cpp-1.4.0/include/parquet/util/visibility.h
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4603ha0m1c8znyqxbslma1vga47n0w3g-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/4603ha0m1c8znyqxbslma1vga47n0w3g-parquet-cpp-1.4.0
/nix/store/cijnqbdy46fc1055ldbrn4gybi3lqi5f-arrow-cpp-0.8.0
/nix/store/vdjsajrwyzyijdi2a1i7hirigjaqjzbj-gflags-2.2.1
/nix/store/4603ha0m1c8znyqxbslma1vga47n0w3g-parquet-cpp-1.4.0
/nix/store/dc0wid0y5k0rm9y2csx5azqq5qvdw5mf-rapidjson-1.1.0
```
