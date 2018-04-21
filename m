From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleitk: init at 1.1.0 (note this only builds the C++ libs, not the Python/Lua/... bindings)
Date: Sat, 21 Apr 2018 20:50:08 +0000
Message-ID: <27451.c383328637@nixpkgs.nixlore.dev>
In-Reply-To: <27451@nixpkgs.nixlore.dev>
References: <27451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27451#issuecomment-383328637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27451&attempt_id=a6a9b387-5033-4e4f-af13-a4a8f297e9a6)

Attempted: simpleitk

Partial log (click to expand)
```
-- Found Lua: /nix/store/4065mlb9qby6l8s8z5p2c2n93bp9lckj-lua-5.1.5/bin/lua (found version "5.1.5")
-- Could NOT find Tclsh (missing: TCL_TCLSH)
-- Processing json files...
-- Processing json files...done
-- Found SWIG: /nix/store/aa6dflj0ypdsf0xdfa5592srpqswg54n-swig-3.0.12/bin/swig (found suitable version "3.0.12", minimum required is "3")
-- Configuring incomplete, errors occurred!
See also "/build/SimpleITK-1.0.0/build/CMakeFiles/CMakeOutput.log".
See also "/build/SimpleITK-1.0.0/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/pv44dyrmyycsxdlr0xrrs5fj1gg6z2gw-simpleitk-1.0.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/pv44dyrmyycsxdlr0xrrs5fj1gg6z2gw-simpleitk-1.0.0.drv' failed
```
