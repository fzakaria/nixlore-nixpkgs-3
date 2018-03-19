From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 01:16:24 +0000
Message-ID: <37196.c374075065@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374075065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=b2d427f7-252c-42eb-8fed-a3dba2cb4de0)

Attempted: arrow-cpp, gflags, rapidjson

Partial log (click to expand)
```
-- Installing: /nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0/include/arrow/python/pyarrow.h
-- Installing: /nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0/include/arrow/python/type_traits.h
-- Installing: /nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0/lib/pkgconfig/arrow-python.pc
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0
/nix/store/3lx8llanv7kr738m6h29idgflj3jnvdf-arrow-cpp-0.8.0
/nix/store/vdjsajrwyzyijdi2a1i7hirigjaqjzbj-gflags-2.2.1
/nix/store/dc0wid0y5k0rm9y2csx5azqq5qvdw5mf-rapidjson-1.1.0
```
