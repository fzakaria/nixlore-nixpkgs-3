From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.1.2 -> 3.2.0
Date: Fri, 24 Aug 2018 09:09:27 +0000
Message-ID: <45559.c415700974@nixpkgs.nixlore.dev>
In-Reply-To: <45559@nixpkgs.nixlore.dev>
References: <45559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45559#issuecomment-415700974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45559&attempt_id=5a62be9d-6fff-4323-87f0-b26ad293f4f1)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Installing: /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/include/nlohmann
-- Installing: /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/include/nlohmann/json.hpp
-- Installing: /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0/lib
patching script interpreter paths in /nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0
/nix/store/5b2fjm9kss54vjwxagx22m85p5qk97s4-nlohmann_json-3.2.0
```
