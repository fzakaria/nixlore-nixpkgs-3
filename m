From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Remove some crossAttrs
Date: Tue, 24 Jul 2018 22:42:35 +0000
Message-ID: <44065.c407575571@nixpkgs.nixlore.dev>
In-Reply-To: <44065@nixpkgs.nixlore.dev>
References: <44065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44065#issuecomment-407575571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44065&attempt_id=664be3a5-8c4e-43e4-89a2-3b8ec1ad8f21)

Attempted: nlohmann_json, prboom

Partial log (click to expand)
```
-- Installing: /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2/lib
patching script interpreter paths in /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2
checking for references to /build in /nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2...
/nix/store/7g685wwh0zvgdj0y261ymm07zdhgqkqd-nlohmann_json-3.1.2
/nix/store/q83rp4g021vw0pgs50dds3gv36jsgj8n-prboom-2.5.0
```
