From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyamlcpp: 0.6.1 -> 0.6.2
Date: Tue, 20 Mar 2018 21:34:54 +0000
Message-ID: <37490.c374764863@nixpkgs.nixlore.dev>
In-Reply-To: <37490@nixpkgs.nixlore.dev>
References: <37490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37490#issuecomment-374764863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37490&attempt_id=e0c05f1c-5e48-4096-9ace-dc4237ddd0f6)

Attempted: libyamlcpp

Partial log (click to expand)
```
Moving /nix/store/i12qkyrg2a9xx3akc606ifd66fc0596r-libyaml-cpp-0.6.2/lib/cmake to /nix/store/lwws13408zrxv9287hprm7b7l1639ykv-libyaml-cpp-0.6.2-dev/lib/cmake
rmdir: failed to remove '/nix/store/i12qkyrg2a9xx3akc606ifd66fc0596r-libyaml-cpp-0.6.2/lib': Directory not empty
Patching '/nix/store/lwws13408zrxv9287hprm7b7l1639ykv-libyaml-cpp-0.6.2-dev/lib/pkgconfig/yaml-cpp.pc' includedir to output /nix/store/lwws13408zrxv9287hprm7b7l1639ykv-libyaml-cpp-0.6.2-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i12qkyrg2a9xx3akc606ifd66fc0596r-libyaml-cpp-0.6.2/lib
patching script interpreter paths in /nix/store/i12qkyrg2a9xx3akc606ifd66fc0596r-libyaml-cpp-0.6.2
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwws13408zrxv9287hprm7b7l1639ykv-libyaml-cpp-0.6.2-dev/lib
patching script interpreter paths in /nix/store/lwws13408zrxv9287hprm7b7l1639ykv-libyaml-cpp-0.6.2-dev
/nix/store/i12qkyrg2a9xx3akc606ifd66fc0596r-libyaml-cpp-0.6.2
```
