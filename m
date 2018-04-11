From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.3 -> 1.9.4
Date: Wed, 11 Apr 2018 04:37:10 +0000
Message-ID: <38719.c380324536@nixpkgs.nixlore.dev>
In-Reply-To: <38719@nixpkgs.nixlore.dev>
References: <38719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38719#issuecomment-380324536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38719&attempt_id=329cc9ee-9702-400f-b627-343ff4cccddc)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib/pkgconfig/libbson-static-1.0.pc
-- Installing: /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib/cmake/libbson-1.0/libbson-1.0-config.cmake
-- Installing: /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib/cmake/libbson-1.0/libbson-1.0-config-version.cmake
-- Installing: /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4/lib
patching script interpreter paths in /nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4
/nix/store/c7wbmsm15vprk4yvlxy8b19zsrx6a2hz-libbson-1.9.4
```
