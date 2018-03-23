From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.1.1 -> 3.1.2
Date: Fri, 23 Mar 2018 01:22:47 +0000
Message-ID: <37679.c375509208@nixpkgs.nixlore.dev>
In-Reply-To: <37679@nixpkgs.nixlore.dev>
References: <37679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37679#issuecomment-375509208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37679&attempt_id=742420d5-0a63-43f0-9df0-ac1ce60c66c4)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Installing: /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2/lib
patching script interpreter paths in /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2
checking for references to /build in /nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2...
/nix/store/088ryn5rpcznzyp4d6qr708blv7fm8zq-nlohmann_json-3.1.2
```
