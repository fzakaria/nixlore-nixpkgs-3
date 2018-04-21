From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleitk: init at 1.1.0 (note this only builds the C++ libs, not the Python/Lua/... bindings)
Date: Sat, 21 Apr 2018 20:58:57 +0000
Message-ID: <27451.c383329916@nixpkgs.nixlore.dev>
In-Reply-To: <27451@nixpkgs.nixlore.dev>
References: <27451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27451#issuecomment-383329916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27451&attempt_id=1393243f-62b1-4785-8399-5a11499131eb)

Attempted: simpleitk

Partial log (click to expand)
```
-- Found Lua: /nix/store/vhgy8bnnzynvaqp4y9w2c0x9j1n9fm6c-lua-5.1.5/bin/lua (found version "5.1.5")
-- Could NOT find Tclsh (missing: TCL_TCLSH)
-- Processing json files...
-- Processing json files...done
-- Found SWIG: /nix/store/pwf1b58icrb0hkmdwbsfli8kiginb9rm-swig-3.0.12/bin/swig (found suitable version "3.0.12", minimum required is "3")
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-simpleitk-1.0.0.drv-0/SimpleITK-1.0.0/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-simpleitk-1.0.0.drv-0/SimpleITK-1.0.0/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/81jfdd9i2manfig8m8sfwr6rbkylyrhg-simpleitk-1.0.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/81jfdd9i2manfig8m8sfwr6rbkylyrhg-simpleitk-1.0.0.drv' failed
```
