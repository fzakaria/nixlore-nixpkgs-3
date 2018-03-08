From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: fix build error with gcc7
Date: Thu, 08 Mar 2018 22:14:26 +0000
Message-ID: <36512.c371642926@nixpkgs.nixlore.dev>
In-Reply-To: <36512@nixpkgs.nixlore.dev>
References: <36512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36512#issuecomment-371642926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36512&attempt_id=63d1ee1e-d59f-48f8-932c-79f1d8289f39)

Partial log (click to expand)
```
-- Installing: /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0/share/doc/RapidJSON/examples/serialize/serialize.cpp
-- Installing: /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0/lib/cmake/RapidJSON/RapidJSONConfig.cmake
-- Installing: /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0/lib/cmake/RapidJSON/RapidJSONConfigVersion.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0/lib 
patching script interpreter paths in /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0
checking for references to /tmp/nix-build-rapidjson-1.1.0.drv-0 in /nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0...
/nix/store/fvx97bhmpyccyi7nccfh8g4nmsh88x0f-rapidjson-1.1.0
```
