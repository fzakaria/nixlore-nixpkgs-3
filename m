From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Wed, 14 Mar 2018 21:27:09 +0000
Message-ID: <35636.c373180542@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373180542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35636&attempt_id=ca364917-0fd6-49ef-b61d-a0b0b354f527)

Attempted: emscriptenPackages.zlib

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rlgsjbf2hp35f29wi2z17vvz12qmmfk-emscripten-zlib-1.2.11-dev/lib 
patching script interpreter paths in /nix/store/9rlgsjbf2hp35f29wi2z17vvz12qmmfk-emscripten-zlib-1.2.11-dev
checking for references to /tmp/nix-build-emscripten-zlib-1.2.11.drv-0 in /nix/store/9rlgsjbf2hp35f29wi2z17vvz12qmmfk-emscripten-zlib-1.2.11-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/n7skclzybwm6c35yqb9b4h4myj06h7vx-emscripten-zlib-1.2.11-static
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7skclzybwm6c35yqb9b4h4myj06h7vx-emscripten-zlib-1.2.11-static/lib 
patching script interpreter paths in /nix/store/n7skclzybwm6c35yqb9b4h4myj06h7vx-emscripten-zlib-1.2.11-static
checking for references to /tmp/nix-build-emscripten-zlib-1.2.11.drv-0 in /nix/store/n7skclzybwm6c35yqb9b4h4myj06h7vx-emscripten-zlib-1.2.11-static...
/nix/store/4vjwq8rnqxz0dx34j8rcwcg3zdnxj4by-emscripten-zlib-1.2.11
```
