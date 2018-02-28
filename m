From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 2.1.0 -> 3.1.1
Date: Wed, 28 Feb 2018 02:23:42 +0000
Message-ID: <35922.c369098925@nixpkgs.nixlore.dev>
In-Reply-To: <35922@nixpkgs.nixlore.dev>
References: <35922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35922#issuecomment-369098925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35922&attempt_id=f8c37c0e-b1ea-4f91-9fed-bdb7284419b7)

Partial log (click to expand)
```
-- Installing: /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/include/nlohmann
-- Installing: /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/include/nlohmann/json.hpp
-- Installing: /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1/lib
patching script interpreter paths in /nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1
/nix/store/a49vj6lwyw9baxl6hy4fkm0giq97ahii-nlohmann_json-3.1.1
```
