From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.1.2 -> 3.2.0
Date: Fri, 24 Aug 2018 09:31:13 +0000
Message-ID: <45559.c415706338@nixpkgs.nixlore.dev>
In-Reply-To: <45559@nixpkgs.nixlore.dev>
References: <45559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45559#issuecomment-415706338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45559&attempt_id=f8e52038-05ce-44e7-a685-87830ffe0280)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Installing: /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0/lib
patching script interpreter paths in /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0
checking for references to /build in /nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0...
/nix/store/56xzxnk2n6ip5g9lhxympp9rwgp2kh5r-nlohmann_json-3.2.0
```
