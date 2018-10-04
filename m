From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Thu, 04 Oct 2018 01:26:59 +0000
Message-ID: <47836.c426855549@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-426855549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=ace95746-34e7-419e-bc54-512045bc4bc9)

Attempted: cpplint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0/lib  /nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0/bin
patching script interpreter paths in /nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0
checking for references to /build in /nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0...
wrapping `/nix/store/46kggqmhymhxw3yghab9qrxdd6s19ivb-cpplint-1.3.0/bin/cpplint'...
running install tests
/nix/store/fih47c6k33lkf0hblsfg1dyp05kw22xa-stdenv-linux/setup: ./cpplint_unittest.py: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/hwf5vd0gf6a00q2x8mmzvfilki76qjyv-cpplint-1.3.0.drv' failed with exit code 126
error: build of '/nix/store/hwf5vd0gf6a00q2x8mmzvfilki76qjyv-cpplint-1.3.0.drv' failed
```
