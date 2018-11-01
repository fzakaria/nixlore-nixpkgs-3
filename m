From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.3.0 -> 3.4.0
Date: Thu, 01 Nov 2018 16:33:10 +0000
Message-ID: <49598.c435100565@nixpkgs.nixlore.dev>
In-Reply-To: <49598@nixpkgs.nixlore.dev>
References: <49598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49598#issuecomment-435100565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49598&attempt_id=4be2d3ef-94b6-4b33-97a2-c45e7b5c2d2d)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Up-to-date: /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/include/nlohmann
-- Up-to-date: /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/include/nlohmann/json.hpp
-- Installing: /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0/lib
patching script interpreter paths in /nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0
/nix/store/4r50bi52q99k65rp9nazr758hmkmbbl2-nlohmann_json-3.4.0
```
