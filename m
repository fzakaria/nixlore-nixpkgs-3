From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.27 -> 1.28
Date: Tue, 20 Mar 2018 18:26:04 +0000
Message-ID: <37475.c374706725@nixpkgs.nixlore.dev>
In-Reply-To: <37475@nixpkgs.nixlore.dev>
References: <37475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37475#issuecomment-374706725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37475&attempt_id=847578cf-0e52-4390-b924-ce77030fae95)

Attempted: libgpgerror

Partial log (click to expand)
```
 ^~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:1026: libgpg_error_la-logging.lo] Error 1
make[3]: Leaving directory '/build/libgpg-error-1.28/src'
make[2]: *** [Makefile:599: all] Error 2
make[2]: Leaving directory '/build/libgpg-error-1.28/src'
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory '/build/libgpg-error-1.28'
make: *** [Makefile:413: all] Error 2
builder for '/nix/store/ky3m1988kq10xyrpnbmswdziqdq688q3-libgpg-error-1.28.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ky3m1988kq10xyrpnbmswdziqdq688q3-libgpg-error-1.28.drv' failed
```
