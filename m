From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.1.1 -> 3.1.2
Date: Fri, 23 Mar 2018 01:01:39 +0000
Message-ID: <37679.c375505849@nixpkgs.nixlore.dev>
In-Reply-To: <37679@nixpkgs.nixlore.dev>
References: <37679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37679#issuecomment-375505849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37679&attempt_id=672e1cf9-5ab4-490e-ba6e-23be90cc3112)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Installing: /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/include/nlohmann
-- Installing: /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/include/nlohmann/json.hpp
-- Installing: /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2/lib
patching script interpreter paths in /nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2
/nix/store/w3xk16jib793fscrad2ng4g1mfjyx6x2-nlohmann_json-3.1.2
```
