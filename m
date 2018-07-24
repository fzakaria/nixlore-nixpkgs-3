From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Remove some crossAttrs
Date: Tue, 24 Jul 2018 22:51:55 +0000
Message-ID: <44065.c407577359@nixpkgs.nixlore.dev>
In-Reply-To: <44065@nixpkgs.nixlore.dev>
References: <44065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44065#issuecomment-407577359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44065&attempt_id=450ad91d-27a6-4bac-8ce2-b5979e9fffde)

Attempted: nlohmann_json, prboom

Partial log (click to expand)
```
-- Installing: /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2/lib
patching script interpreter paths in /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2
checking for references to /build in /nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2...
/nix/store/5022gzwr7by6jva3256azvd5f4vkjj77-nlohmann_json-3.1.2
/nix/store/zfziac57wd5nxmxna5mzfbnw3hpg47pv-prboom-2.5.0
```
