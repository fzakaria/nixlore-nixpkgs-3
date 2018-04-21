From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleitk: init at 1.1.0 (note this only builds the C++ libs, not the Python/Lua/... bindings)
Date: Sat, 21 Apr 2018 21:09:26 +0000
Message-ID: <27451.c383331396@nixpkgs.nixlore.dev>
In-Reply-To: <27451@nixpkgs.nixlore.dev>
References: <27451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27451#issuecomment-383331396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27451&attempt_id=c2a9aea1-4d85-483b-90d6-10a1dbfec0d8)

Attempted: simpleitk

Partial log (click to expand)
```
-- Found Lua: /nix/store/czdy5x0w1k66c3r5n8x0idz3i2qpimz6-lua-5.1.5/bin/lua (found version "5.1.5")
-- Could NOT find Tclsh (missing: TCL_TCLSH)
-- Processing json files...
-- Processing json files...done
-- Found SWIG: /nix/store/sfkxsqvhxcwcmz206gi91y0hfs5s7nk0-swig-3.0.12/bin/swig (found suitable version "3.0.12", minimum required is "3")
-- Configuring incomplete, errors occurred!
See also "/build/SimpleITK-1.0.0/build/CMakeFiles/CMakeOutput.log".
See also "/build/SimpleITK-1.0.0/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/4wbdxg90vxcjjj20ly39asr2n3mzr8hx-simpleitk-1.0.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/4wbdxg90vxcjjj20ly39asr2n3mzr8hx-simpleitk-1.0.0.drv' failed
```
